<?php

namespace App\Jobs\Protheus;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use Illuminate\Support\Facades\Http;
use Mail;
use Storage;

use App\Models\Protheus\SA1;
use App\Models\Protheus\SU5;
use App\Models\Protheus\SUS;
use App\Models\Protheus\AC8;
use App\Mail\ErroMail;
use App\Mail\FichaClienteMail;
use App\Models\Cobranca\AnaliseCredito;
use App\Models\Cobranca\Operador;
use App\Models\FichaCliente;
use App\Models\FichaClienteInteracao;

class ClientesJob implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    public $tries = 2;
    public $timeout = 300;

    private $operacao;
    private $parametros;
    private $log;
    /**
     * Create a new job instance.
     *
     * @return void
     */
    public function __construct($operacao, $parametros, $log) {
        $this->operacao = $operacao;
        $this->parametros = $parametros;
        $this->log = $log;
    }

    /**
     * Execute the job.
     *
     * @return void
     */
    public function handle() {
        if ($this->wsdl = config("protheus.webservice.wsdl.{$this->operacao}", false)) {
            $this->{$this->operacao}();
        }
    }


    /**
     * Método Liberação Financeira de pedidos
     */
    private function inclusao_cliente() {
        $ret = null;
        try {
            $response = Http::post(config('protheus.webservice.rest.inclusao_cliente'), $this->parametros)->json();
            if (@$response['errorCode'] === '0') {
                $this->log->erro = 'F';
                $this->log->datafim = date('Y-m-d H:i:s');
                $ret = @$response['recno'];
            } else {
                $this->log->erro = 'T';
                $this->log->datafim = date('Y-m-d H:i:s');
                $this->log->mensagem = @$response['errorMessage'];
            }
            $this->log->dados = json_encode($response);
            $this->log->chave = @$response['codigo'];
            $this->log->save();

            if ($this->log->erro == 'T') {
                throw new \Exception(@$response['errorMessage']);
            }

            return $ret;
        } catch (\Exception $ex) {
            $this->log->erro = 'T';
            $this->log->mensagem = $ex->getMessage();
            $this->log->datafim = date('Y-m-d H:i:s');
            $this->log->save();
            //Dispara email para o TI
            $message = (new ErroMail('Erro na inclusão de Cliente via ExecAuto', ['mensagem' => $this->log->mensagem]))->onQueue('emails');
            Mail::queue($message);
            return false;
        }
    }

    private function inclusao_cliente_ficha() {
        //Parametros é uma instancia de FichaCliente
        $ficha = $this->parametros;
        $this->parametros = $ficha->prepareExecAuto();
        $this->log->parametros = json_encode($this->parametros);
        if ($recno = $this->inclusao_cliente()) {
            $cliente = SA1::find($recno);
            //Se conseguiu inserir atualiza a ficha e dispara email
            $ficha->codigo_protheus = $cliente->A1_COD;
            $ficha->save();
            //Atualiza Prospect para status = cliente
            SUS::where('US_CGC', $cliente->A1_CGC)->update(['US_STATUS' => '5']);

            $this->moveArquivos($ficha, $cliente);

            $this->registraOcorrencia($ficha, $cliente);
            //Insere contatos no protheus
            if ($ficha->nome_cont_fin || $ficha->nome_cont_com) {
                $this->insereContatos($ficha, $cliente);
            }
            $message = (new FichaClienteMail('A', $cliente))->onQueue('emails');
            Mail::to($ficha->usuario->email)->queue($message);
        }
    }

    private function insereContatos($ficha, $cliente) {
        $ultCodProtheus = SU5::withoutGlobalScope('semdeletados')->max('U5_CODCONT');
        if ($ficha->nom_cont_fin) {
            $ultCodProtheus++;
            $contatoProtheus = SU5::create([
                'U5_FILIAL' => '01',
                'U5_CODCONT' => str_pad($ultCodProtheus, 6, '0', STR_PAD_LEFT),
                'U5_CONTAT' => $ficha->nome_cont_fin,
                'U5_DDD' => $ficha->ddd_cont_fin,
                'U5_FONE' => $ficha->fone_cont_fin,
                'U5_EMAIL' => $ficha->email_cont_fin,
                'U5_FCOM1' => $ficha->fone_cont_fin,
                'U5_MSBLQL' => '2',
                'U5_CODUSR' => '000000',
                'U5_SOLICTE' => '2',
                'U5_ATIVO' => '1',
                'U5_CLIENTE' => $cliente->A1_COD,
                'U5_LOJA' => $cliente->A1_LOJA
            ]);
            AC8::create([
                'AC8_FILIAL' => '01',
                'AC8_FILENT' => '01',
                'AC8_ENTIDA' => 'SA1',
                'AC8_CODENT' => "{$cliente->A1_COD} {$cliente->A1_LOJA}",
                'AC8_CODCON' => str_pad($ultCodProtheus, 6, '0', STR_PAD_LEFT)
            ]);
        }
        if ($ficha->nom_cont_com) {
            $ultCodProtheus++;
            $contatoProtheus = SU5::create([
                'U5_FILIAL' => '01',
                'U5_CODCONT' => str_pad($ultCodProtheus, 6, '0', STR_PAD_LEFT),
                'U5_CONTAT' => $ficha->nome_cont_com,
                'U5_DDD' => $ficha->ddd_cont_com,
                'U5_FONE' => $ficha->fone_cont_com,
                'U5_EMAIL' => $ficha->email_cont_com,
                'U5_FCOM1' => $ficha->fone_cont_com,
                'U5_MSBLQL' => '2',
                'U5_CODUSR' => '000000',
                'U5_SOLICTE' => '2',
                'U5_ATIVO' => '1',
                'U5_CLIENTE' => $cliente->A1_COD,
                'U5_LOJA' => $cliente->A1_LOJA
            ]);
            AC8::create([
                'AC8_FILIAL' => '01',
                'AC8_FILENT' => '01',
                'AC8_ENTIDA' => 'SA1',
                'AC8_CODENT' => "{$cliente->A1_COD} {$cliente->A1_LOJA}",
                'AC8_CODCON' => str_pad($ultCodProtheus, 6, '0', STR_PAD_LEFT)
            ]);
        }
    }

    private function registraOcorrencia($ficha, $cliente) {
        //Registra Liberacao Financeira
        $liberacaoFin = FichaClienteInteracao::where(['liberacao' => 'fin', 'aprovado' => 'S', 'idficha' => $ficha->idficha])->first();
        $operador = Operador::where('COB001_NOME_REDUZ', strtoupper($liberacaoFin->usuario->username))->first();
        AnaliseCredito::create([
            'COB009_CLIENTE' => $cliente->A1_COD,
            'COB009_LOJA' => $cliente->A1_LOJA,
            'COB009_NOME_CLIENTE' => $cliente->A1_NOME,
            'COB009_NOME_CLIENTE_RED' => $cliente->A1_NREDUZ,
            'COB001_ID' => $operador ? $operador->COB001_ID : 8, //Admin,
            'COB009_TEXTO' => strtoupper(tirarAcentos($ficha->observacoes)),
            'COB009_TIPO' => 'C',
            'COB009_ATIVO' => 'S'
        ]);
        
        //Registra liberação de cadastro
        $liberacaoCad = FichaClienteInteracao::where(['liberacao' => 'cad', 'aprovado' => 'S', 'idficha' => $ficha->idficha])->first();
        $operador = Operador::where('COB001_NOME_REDUZ', strtoupper($liberacaoCad->usuario->username))->first();
        AnaliseCredito::create([
            'COB009_CLIENTE' => $cliente->A1_COD,
            'COB009_LOJA' => $cliente->A1_LOJA,
            'COB009_NOME_CLIENTE' => $cliente->A1_NOME,
            'COB009_NOME_CLIENTE_RED' => $cliente->A1_NREDUZ,
            'COB001_ID' => $operador ? $operador->COB001_ID : 8, //Admin,
            'COB009_TEXTO' => strtoupper(tirarAcentos($liberacaoCad->interacao)),
            'COB009_TIPO' => 'C',
            'COB009_ATIVO' => 'S'
        ]);
    }

    private function moveArquivos(FichaCliente $ficha, SA1 $cliente){
        foreach ($ficha->documentos as $doc) {
            $novoPath = "{$cliente->vendedor->A3_NOME}/{$cliente->A1_COD}_{$cliente->A1_LOJA}_{$cliente->A1_NOME}/" . date('Y') . "/{$doc->nome}";
            Storage::disk('ficha_cliente_doc')->move($doc->path, $novoPath);
            $doc->path = $novoPath;
            $doc->save();
        }
    }
}
