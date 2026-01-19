<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Storage;
use PDF;
use Maatwebsite\Excel\Facades\Excel;

use App\Jobs\IntegracaoSimFreteJob;
use App\Jobs\DesligaColaboradorJob;
use App\Jobs\IntegracaoArduinoJob;
use App\Jobs\IARecorrenciaJob;
use App\Jobs\IARecorrenciaClienteJob;
use App\Jobs\ImportaDatasusJob;
use App\Jobs\NotificaPedidosBloquedosJob;
use App\Jobs\IASituacaoClientesJob;
use App\Jobs\ImportaProdEspecialidadeJob;
use App\Jobs\ImportaAnvisaJob;
use App\Jobs\ImportaContatosEOX;
use App\Jobs\Protheus\PedidosJob;
use App\Jobs\IADemandasJob;
use App\Imports\LicPropostaImport;
use App\Jobs\EnviaEmailFabricanteJob;
use App\Jobs\IntegracaoPharmalinkJob;
use App\Jobs\MonitorPedidosJob;
use App\Jobs\IntegracaoLojaIntegradaJob;
use App\Jobs\IntegracaoSparkJob;
use App\Jobs\DiversosJob;
use App\Imports\PrecoGovernoAnvisaImport;
use App\Jobs\IntegracaoInterPlayersJob;
use App\Jobs\IntegracaoFidelizeJob;
use App\Jobs\IntegracaoABCFarmaJob;

use App\Models\Integracao;
use App\Models\WSProtheusLog;
use App\Models\Arquivo;
use App\Models\Usuario;
use App\Models\Romaneio;
use App\Models\UsuarioLembrete;
use App\Models\ProspeccaoInteracao;
use App\Models\Protheus\SUS;
use App\Models\Protheus\SU5;
use App\Models\Protheus\AC8;
use App\Models\Protheus\SF2;

use Carbon\Carbon;
use Mail;

class JobsController extends Controller
{
    public function __construct() {
        $this->middleware('jobs');
    }

    public function simfrete(Request $request) {
        if ($request->boolean('once')) {
            IntegracaoSimFreteJob::dispatch($request->alvo, $request->all())->onQueue('integracao_simfrete');
            return true;
        }
        $integracao = Integracao::firstOrCreate(['origem' => 'simfrete', 'destino' => 'intranet', 'alvo' => $request->get('alvo')],['ultima' => '2015-01-01']);
        $dia = Carbon::create($integracao->ultima);
        $limite = Carbon::now();
        while($dia->lt($limite)) {
            $params =  [ 'data' => $dia->format('Y-m-d') ];
             IntegracaoSimFreteJob::dispatch($request->alvo, $params)->onQueue('integracao_simfrete');
            //(new IntegracaoSimFreteJob($request->alvo, $params))->handle();
            $dia->addDay();
            $integracao->update(['ultima' => $dia->format('Y-m-d')]);
        }
    }

    public function desligarColaborador(Request $request) {
        return DesligaColaboradorJob::dispatch()->onQueue('deslig_colaborador');
    }

    /**
     * Realiza leitura dos sensores de temperatura e umidade
     */
    public function lerSensores() {
        return (new IntegracaoArduinoJob())->handle();
    }

    /**
     * IA Recorrencia Agilmed
     */
    public function recorrencia(Request $request) {
        if ($request->get('carga_inicial')) {
            $integracao = Integracao::firstOrCreate(['origem' => 'bi_faturamento', 'destino' => 'intranet', 'alvo' => 'recorrencia_cliente'],['ultima' => '2015-01-01']);
            $dia = Carbon::create($integracao->ultima);
            $limite = Carbon::now();
            while($dia->lt($limite)) {
                if ($request->get('tipo') == 'cliente') {
                    IARecorrenciaClienteJob::dispatch($dia->format('Y-m-d'), 'metricas')->onQueue('recorrencia');
                } else {
                    IARecorrenciaJob::dispatch($dia->format('Y-m-d'), 'metricas')->onQueue('recorrencia');
                }
                $dia->addDay();
            }
        } else {
            if ($request->get('tipo') == 'cliente') {
                return IARecorrenciaClienteJob::dispatch($request->get('data', Carbon::now()->subDay()->format('Y-m-d')), $request->get('alvo'))->onQueue('recorrencia');
                //return (new IARecorrenciaClienteJob($request->get('data', Carbon::now()->subDay()->format('Y-m-d')), $request->get('alvo')))->handle();
            }
        return IARecorrenciaJob::dispatch($request->get('data', Carbon::now()->subDay()->format('Y-m-d')), $request->get('alvo'))->onQueue('recorrencia');
        }
    }

    /*
     * Importa datasus
     */
    public function datasus(Request $request) {
        (new ImportaDatasusJob($request->get('funcao')))->handle();
        // return ImportaDatasusJob::dispatch($request->get('funcao'))->onQueue('datasus');
    }

    /**
     * Verifica pedidos bloqueados
     */
    public function pedidosbloqueados(Request $request) {
        return (new NotificaPedidosBloquedosJob)->handle();
    }

    /**
     * Situação Clientes
     */
    public function situacaoClientes(Request $request) {
        // (new IASituacaoClientesJob('situacao_cliente_mes'))->handle();
        IASituacaoClientesJob::dispatch($request->get('funcao'))->onQueue('situacao_clientes');
    }

    /*
     * Produto Especialidade
     */
    public function produtosEspecialidades(Request $request) {
        $especialidades = $request->file('especialidades', null);
        $produtos = $request->file('produtos', null);
        (new ImportaProdEspecialidadeJob($especialidades, $produtos))->handle();
    }

    /**
     * Importação ANVISA
     */
    public function importaAnvisa(Request $request) {
        $precos = Storage::putFile('anvisa', $request->file('arquivo'));
        // (new ImportaAnvisaJob($precos))->handle();
        ImportaAnvisaJob::dispatch($precos)->onQueue('integracao_anvisa');
        return resposta('', false, 'Importação de preços Anvisa agendada');
    }

    /**
     * Importação CONTATOS
     */
    public function importaContatos(Request $request) {
        $contatos = $request->file('contatos');
        $empresas = $request->file('empresas');
        (new ImportaContatosEOX($contatos, $empresas))->handle();
        return resposta('', false, '');
    }

    /**
     * Liberação de pedidos
     */
    public function liberarPedidos(Request $request) {
        $request->validate([
            'operacao' => 'required',
            'parametros' => 'required'
        ]);
        $log = WSProtheusLog::create([
            'operacao' => $request->operacao,
            'parametros' => json_encode($request->parametros),
            'dataini' => date('Y-m-d H:i:s'),
            'chave' => @$request->parametros['chave']
        ]);
        PedidosJob::dispatch($request->operacao, $request->parametros, $log)->onQueue('ws_protheus');
        return resposta(null, false, 'Agendada liberação do pedido');
    }


    public function demandas(Request $request) {
        $data = $request->get('data', date('Y-m-d'));
        $alvo = $request->get('alvo');

        (new IADemandasJob($alvo, $data))->handle();
        return resposta(null, false, 'Agendada integração.');
    }

    /**
     * Licitações
     * Função que recebe um arquivo Excel de proposta e retorna ZIP com os arquivos de registro dos itens
     */
    public function arquivosProposta(Request $request) {
        $request->validate([
            'arquivo' => 'required|mimes:csv,txt'
        ]);
        $itens = Excel::toArray(new LicPropostaImport, $request->file('arquivo'));
        $arquivos = [];
        foreach ($itens[0] as $item) {
            if ($arquivo = Arquivo::where('nome', 'like', $item['registro'] . '%')->first()) {
                $arquivo->nome = "REGISTRO ITEM NUMERO " . $item['item'] . '.pdf';
                array_push($arquivos, $arquivo);
            }
        }
        $zip = Arquivo::zipar($arquivos);
        $headers = [
            'Content-Type' => 'application/zip',
        ];
        return response()->download($zip, 'produtos.zip', $headers);
    }

    /**
     * Função para testes de visual de emails
     */
    public function renderMail(Request $request) {
        if ($lembrete = UsuarioLembrete::find($request->get('id', 0))) {
            //return view($request->get('view'), ['lembrete' => $lembrete]);
            Mail::to(['ti@medlive.com.br'])->send(new \App\Mail\LembreteMail($lembrete));
        }
    }

    /**
     * Função para testes de visual do blade
     */
    public function renderHtml(Request $request) {
        $romaneio = Romaneio::find(4);
        $notas = SF2::whereIn('R_E_C_N_O_', $romaneio->itens->pluck('recno_sf2'))->get();
        $pdf = PDF::loadView('pdf.romaneio', ['notas' => $notas, 'romaneio' => $romaneio]);
        return $pdf->download('romaneio.pdf');
        // return view('pdf.romaneio', ['notas' => $notas, 'romaneio' => $romaneio]);
    }

    /** Importar Prospects Grasiano */
    public function importarProspects(Request $request) {
        $arquivo = $request->file('arquivo');
        $file = fopen($arquivo->getPathName(), 'r');
        $cabecalho = true;
        while (($linha = fgetcsv($file, 0, ';')) !== FALSE){
            if ($cabecalho) {
                $cabecalho = !$cabecalho;
                continue;
            }
            //Insere SUS
            if (is_numeric($linha[1])) {
                continue;
            }
            $sus = SUS::updateOrCreate(['US_NOME' => tirarAcentos(utf8_encode(strtoupper($linha[0])))], [
                'US_MUN' => tirarAcentos(strtoupper(utf8_encode($linha[3]))),
                'US_EST' => strtoupper($linha[4]),
                'US_TEL' => trim($linha[7]),
                'US_ORIGEM' => 'Z',
                'US_STATUS' => '0',
                'US_COD' => SUS::proxCod(),
                'US_FILIAL' => '01',
                'US_CGC' => substr(str_replace(['.','/','-',' '], '', $linha[2]), 0, 14),
                'U5_LOJA' => empty($linha[2]) ? '01' : substr(str_replace(['.','/','-',' '], '', $linha[2]), 10, 2)
            ]);
        }
    }

    //Email para fornecedores contando relação de NFS vendidas
    public function emailFornecedor(Request $request) {
        return (new EnviaEmailFabricanteJob(Carbon::create('2020-08-20')))->handle();
    }

    /** Pharmalink */
    public function pharmalink(Request $request) {
        return (new IntegracaoPharmalinkJob($request->acao))->handle();
    }

    /**Executar monitor de pedidos */
    public function monitorPedidos(Request $request) {
        return (new MonitorPedidosJob)->handle();
    }

    /** Equalização Spark A Endereçar */
    public function integrarSpark(Request $request) {
        return (new IntegracaoSparkJob($request->acao))->handle();
    }

    /** Equalização Spark A Endereçar */
    public function lojaintegrada(Request $request) {
        return (new IntegracaoLojaIntegradaJob('tudo'))->handle();
    }

    /** Equalização Spark A Endereçar */
    public function diversos(Request $request) {
        // (new DiversosJob($request->funcao))->handle();
        return DiversosJob::dispatch($request->funcao)->onQueue('diversos');
    }

    /**Importar Anvisa Preço Governo */
    public function importaPG(Request $request) {
        $file = $request->file('arquivo')->store('preco_governo');
        Excel::import(new PrecoGovernoAnvisaImport, storage_path("app/$file"));
    }

    /** Gera metas de vendedor */
    public function metavendedor(Request $request) {
        return \App\Models\CRM\VendedorMeta::preparaMetas();
    }

    /** Gera metas de vendedor */
    public function interplayers(Request $request) {
        return (new IntegracaoInterPlayersJob($request->get('funcao')))->handle();
    }

    /** Gera metas de vendedor */
    public function fidelize(Request $request) {
        return (new IntegracaoFidelizeJob($request->get('funcao'), $request->get('params', [])))->handle();
    }

    /*** ABCFarma Produtos  */
    public function abcfarma(Request $request) {
        return (new IntegracaoABCFarmaJob($request->get('acao')))->handle();
    }
}
