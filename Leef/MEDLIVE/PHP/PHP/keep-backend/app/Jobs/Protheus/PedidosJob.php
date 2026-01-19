<?php

namespace App\Jobs\Protheus;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use Illuminate\Support\Facades\Http;

use App\Models\WSProtheusLog;
use App\Models\Parametro;
use App\Jobs\IntegracaoSparkJob;

class PedidosJob implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    public $tries = 1;

    private $operacao;
    private $parametros;
    private $log;
    private $wsdl;
    private $client;
    /**
     * Create a new job instance.
     *
     * @return void
     */
    public function __construct($operacao, $parametros, $log = null) {
        $this->operacao = $operacao;
        $this->parametros = $parametros;
        $this->log = $log ?? WSProtheusLog::create(['operacao' => $operacao, 'parametros' => json_encode($parametros), 'dataini' => date('Y-m-d H:i:s') ]);
    }

    /**
     * Execute the job.
     *
     * @return void
     */
    public function handle() {
        $this->wsdl = config("protheus.webservice.wsdl.{$this->operacao}", false);
        $rest = config("protheus.webservice.rest.{$this->operacao}", false);
        if ($this->wsdl || $rest) { 
            return $this->{$this->operacao}();
        }
    }

    /**
     * Método Liberação Financeira de pedidos
     */
    private function lib_ped() {
        try {
            $this->client = new \SoapClient($this->wsdl, config('protheus.webservice.options', []));
            $params = array_change_key_case($this->parametros, CASE_UPPER);
            $retorno = $this->client->LIB_PED($params);
            //Analisa resultado
            $resultF = @$retorno->LIB_PEDRESULT;
            $this->log->erro = (is_soap_fault($retorno) || (@$resultF->ERRO)) ? 'T' : 'F';
            $this->log->dados = is_soap_fault($retorno) ? null : $resultF;
            $this->log->mensagem = is_soap_fault($retorno) ? $retorno->faultstring : @$resultF->MENSAGEM;
            $this->log->datafim = date('Y-m-d H:i:s');
            $this->log->save();

            unset($this->client);
        } catch (\Exception $ex) {
            $this->log->erro = 'T';
            $this->log->mensagem = $ex->getMessage();
            $this->log->datafim = date('Y-m-d H:i:s');
            $this->log->save();

            unset($this->client);
        }
    }

    /**
     * Método Liberação Financeira de pedidos
     */
    private function lib_ped_regra() {
        try {
            $this->client = new \SoapClient($this->wsdl, config('protheus.webservice.options', []));
            $params = array_change_key_case($this->parametros, CASE_UPPER);
            $retorno = $this->client->LIB_PED_REGRA($params);
            //Analisa resultado
            $resultF = @$retorno->LIB_PED_REGRARESULT;
            $this->log->erro = (is_soap_fault($retorno) || (@$resultF->ERRO)) ? 'T' : 'F';
            $this->log->dados = is_soap_fault($retorno) ? null : $resultF;
            $this->log->mensagem = is_soap_fault($retorno) ? $retorno->faultstring : @$resultF->MENSAGEM;
            $this->log->datafim = date('Y-m-d H:i:s');
            $this->log->save();

            unset($this->client);
        } catch (\Exception $ex) {
            $this->log->erro = 'T';
            $this->log->mensagem = $ex->getMessage();
            $this->log->datafim = date('Y-m-d H:i:s');
            $this->log->save();

            unset($this->client);
        }
    }

    /**
     * Método que realiza a Geração de Documento e Transmissão
     * O attributo parâmetros precisa conter a chave PEDIDO e FILIAL
     */
    private function fat_pedido() {
        $ret = null;
        $pedido = @$this->parametros['pedido'];
        $filial = @$this->parametros['filial'];
        $ordem = @$this->parametros['ordem'];
        $refaturamento = boolval(@$this->parametros['refaturamento']);
        if ($pedido && $filial) {
            $response = Http::post(config('protheus.webservice.rest.fat_pedido'), [ 
                'FILIAL' => $filial,
                'EMPRESA' => '01',
                'PEDIDO' => $pedido,
                'ORDEM' => $ordem,
                'REFATURAMENTO' => $refaturamento
            ]);
            $response = json_decode(utf8_encode($response->body()), true);
            if (@$response['errorCode'] === '0') {
                $this->log->erro = 'F';
                $this->log->datafim = date('Y-m-d H:i:s');
                $ret = explode('/', @$response['id_protheus'] ?? '');

                //Impressao automatica de etiquetas
                $v = Parametro::getParametro('zebra_impressao_automatica');
                if (boolval($v)) {
                    IntegracaoSparkJob::dispatch('I', [], $ordem)->onQueue('impressoes');
                }
            } else {
                $this->log->erro = 'T';
                $this->log->datafim = date('Y-m-d H:i:s');
                $this->log->mensagem = @$response['errorMessage'];
            }
            $this->log->dados = json_encode($response);
            $this->log->chave = $pedido;
            $this->log->save();

            return $ret;
        }
    }

    /**
     * Transmissão de Notas Fiscais
     */
    private function transmitir() {
        $filial = @$this->parametros['filial'];
        $doc = @$this->parametros['doc'];
        $cliente = @$this->parametros['cliente'];
        $loja = @$this->parametros['loja'];
        if ($filial && $doc && $cliente && $loja) {
            $response = Http::post(config('protheus.webservice.rest.transmitir'), [ 
                'FILIAL' => $filial,
                'DOC' => $doc,
                'SERIE' => "1",
                'CLIENTE' => $cliente,
                'LOJA' => $loja
            ])->json();
            if (@$response['errorCode'] === '0') {
                $this->log->erro = 'F';
                $this->log->datafim = date('Y-m-d H:i:s');
            } else {
                $this->log->erro = 'T';
                $this->log->datafim = date('Y-m-d H:i:s');
                $this->log->mensagem = @$response['errorMessage'];
            }
            $this->log->dados = json_encode($response);
            $this->log->chave = $doc;
            $this->log->save();
        }
    }
}
