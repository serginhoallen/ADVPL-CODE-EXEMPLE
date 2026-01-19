<?php

namespace App\Jobs;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use DB;

use App\Models\PedidoMonitor;
use App\Models\Protheus\SC5;
use App\Models\Protheus\SF2;
use App\Models\WSProtheusLog;

class MonitorPedidosJob implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    private $status = [
        50 => 'Incluído',
        100 => 'Bloqueio Regra',
        150 => 'Bloqueio Crédito',
        200 => 'Bloqueio Estoque',
        250 => 'Registrado WMS',
        0 => 'Registrado WMS',
        300 => 'Aguardando Separação',
        500 => 'Em Separação',
        600 => 'Aguardando Conferência',
        800 => 'Gerando Doc. Saída',
        900 => 'Faturado'
    ];

    private $geradoc;
    private $pedido;
    private $monitor_reg;
    /**
     * Create a new job instance.
     *
     * @return void
     */
    public function __construct($geradoc = false, SC5 $pedido = null, PedidoMonitor $monitor = null) {
        $this->geradoc = $geradoc;
        $this->pedido = $pedido;
        $this->monitor_reg = $monitor;
    }

    /**
     * Execute the job.
     *
     * @return void
     */
    public function handle() {
        if ($this->geradoc) {
            $this->docSaida();
        } else {
            $this->analisaPedidos();
        }
    }

    private function analisaPedidos() {
        //Valida pedidos com status < 600 (Ainda não encaminhados para geração de nota)
        $pedidos = PedidoMonitor::where('cod_status', '<', 600);
        foreach ($pedidos->cursor() as $pedido) {
            $cod_status = $pedido->cod_status;
            $pedidoProtheus = SC5::where(['C5_FILIAL' => $pedido->filial, 'C5_NUM' => $pedido->pedido])->first(['C5_FILIAL','C5_NUM','R_E_C_N_O_']);
            $cod_status = $this->verificaBloqRegra($pedidoProtheus) 
                ?? $this->verificaBloqCredito($pedidoProtheus)
                ?? $this->verificaBloqEstoque($pedidoProtheus)
                ?? $cod_status < 250 ? $this->statusEncSpark($pedidoProtheus) : null
                ?? $this->statusSpark($pedidoProtheus)
                ?? $cod_status;
            $pedido->update(['cod_status' => $cod_status, 'status' => $this->status[$cod_status]]);
            if ($cod_status == 600) {
                // MonitorPedidosJob::dispatch(true, $pedidoProtheus)->onQueue('gera_docs');
                (new MonitorPedidosJob(true, $pedidoProtheus, $pedido))->handle();
            }
        }
    }

    //Verifica bloqueio de regra do pedido e retorna TRUE ou FALSE
    private function verificaBloqRegra($sc5) {
        if ($sc5->C5_BLQ != '') {
            return 100;
        }
        return null;
    }

    //Verifica bloqueio de crédito do pedido e retorna TRUE ou FALSE
    private function verificaBloqCredito($sc5) {
        foreach ($sc5->SC9 as $c9) {
            if (in_array($c9->C9_BLCRED, ['01','04','05'])) {
                return 150;
            }
        }
        return null;
    }

    //Verifica bloqueio de estoque do pedido e retorna TRUE ou FALSE
    private function verificaBloqEstoque($sc5) {
        foreach ($sc5->SC9 as $c9) {
            if (in_array($c9->C9_BLEST, ['02','03'])) {
                return 200;
            }
        }
        return null;
    }

    //Verifica se o pedido já foi encaminhado ao sistema da Spark
    private function statusEncSpark($sc5) {
        foreach ($sc5->SC9 as $c9) {
            if ($c9->C9_ORDSEP != '') {
                return 250;
            }
        }
        return null;
    }

    //Define Status do Spark
    private function statusSpark($sc5) {
        $chave = null;
        if ($sc9 = $sc5->SC9->first()) {
            $chave = $sc9->C9_FILIAL . $sc9->C9_ORDSEP . '-' . $sc9->C9_PEDIDO; 
        }
        $ds = DB::connection('spark')->table('los_customerorder')->where('externalnumber', $chave)->first();
        return @$ds->status;
    }

    //Realiza a criação do doc de saida e transmissao
    private function docSaida() {
        $params = [ 'FILIAL' => $this->pedido->C5_FILIAL, 'PEDIDO' => $this->pedido->C5_NUM, 'ORDEMSEP' => $this->pedido->SC9->firstWhere('C9_ORDSEP', '<>', '')->C9_ORDSEP ];
        $log = WSProtheusLog::create([ 'operacao' => 'gerar_nf', 'parametros' => json_encode($params),  'dataini' => date('Y-m-d H:i:s') ]);
        try {
            $client = new \SoapClient(config('protheus.webservice.wsdl.notas'), config('protheus.webservice.options', []));
            $retorno = $client->GERARNF(['DADOSPED' => $params]);
            //Analisa resultado
            $resultF = @$retorno->GERARNFRESULT;
            foreach ($resultF as $result) {
                $this->monitor_reg->num_nf = $result->NOTA;
                $this->monitor_reg->serie_nf = $result->SERIE;
                $this->monitor_reg->chave_nf = $result->CHAVE;
                $this->monitor_reg->cod_status = 900;
                $this->monitor_reg->status = $this->status[900];

                //Se tem chave pega as informações na F2
                if (!empty($result->CHAVE)) {
                    $sf2 = SF2::where('F2_CHVNFE', $result->CHAVE)->first();
                    $this->monitor_reg->status_nota = $sf2->danfe->STATUS;
                    $this->monitor_reg->mensagem_nota = @config('protheus.status_nota')[$sf2->danfe->STATUS];
                    $this->monitor_reg->recno_sa4 = @$sf2->transportadora->R_E_C_N_O_;
                }
                $this->monitor_reg->save();
            }
            $log->erro = (is_soap_fault($retorno) || (@$resultF->ERRO)) ? 'T' : 'F';
            $log->dados = is_soap_fault($retorno) ? null : $resultF;
            $log->mensagem = is_soap_fault($retorno) ? $retorno->faultstring : json_encode(@$resultF->MENSAGEM);
            $log->datafim = date('Y-m-d H:i:s');
            $log->save();

            unset($client);
        } catch (\Exception $ex) {
            $log->erro = 'T';
            $log->mensagem = $ex->getMessage();
            $log->datafim = date('Y-m-d H:i:s');
            $log->save();

            unset($client);
        }
    }
}
