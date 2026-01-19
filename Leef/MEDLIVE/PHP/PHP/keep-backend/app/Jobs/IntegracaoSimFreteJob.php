<?php

namespace App\Jobs;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use GuzzleHttp\Client;
use GuzzleHttp\RequestOptions;
use Log;
use Carbon\Carbon;
use DB;

use App\Models\Integracao;
use App\Models\SimFrete;

class IntegracaoSimFreteJob implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    private $acao;
    private $params;

    public $tries = 2;
    public $timeout = 7200;

    /**
     * Create a new job instance.
     *
     * @return void
     */
    public function __construct($acao, $params){
        $this->acao = $acao;
        $this->params = $params;
    }

    /**
     * Execute the job.
     *
     * @return void
     */
    public function handle() {
        switch ($this->acao) {
            case 'importar_notas': $this->importarNotas(); break;
            case 'importar_docs_transporte': $this->importaNotasTransporte(); break;
            case 'importar_faturas': $this->importaFaturas(); break;
            case 'ajusta_faturas': $this->ajustaFaturas(); break;
        }
    }

    /**
     * Método que busca as notas emitidas após a ultima integração
     */
    private function importarNotas() {
        $http = new Client([ 'base_uri' => config('simfrete.url') ]);
        $diaini = Carbon::create($this->params['data']);

        $body = config('simfrete.credenciais');
        $body['emissaoDe'] = $diaini->toIso8601String();
        $body['emissaoAte'] = $diaini->addDays(1)->subMinute()->toIso8601String();

        $notas = json_decode($http->request('POST', 'NotaFiscalService/consultar', [
            'verify' => false,
            RequestOptions::JSON => $body
        ])->getBody());
        foreach ((array)@$notas->results as $nota) {
            //Só tenta inserir nota se a mesma não existir na base ainda
            $notaBD = @$nota->nfChave ?
                SimFrete\NotaFiscal::where('chave', $nota->nfChave)->first() :
                SimFrete\NotaFiscal::where('numero', $nota->nfNumero)->first();
            if (!$notaBD) {
                $idorigem = SimFrete\Localidade::firstOrCreate([ 'nome' => tirarAcentos(@$nota->origemLocalidade) ?? 'VERA CRUZ', 'uf' => @$nota->origemUf ?? 'RS' ])->idlocalidade;
                $iddestino = @$nota->destinoLocalidade ? SimFrete\Localidade::firstOrCreate([ 'nome' => tirarAcentos($nota->destinoLocalidade), 'uf' => @$nota->destinoUf ?? 'RS' ])->idlocalidade : null;
                $idemitente = SimFrete\Pessoa::firstOrCreate([ 'cpfcnpj' => $nota->emitenteCnpj ], [ 'nome' => $nota->emitenteNome ])->idpessoa;
                $iddestinatario = SimFrete\Pessoa::firstOrCreate([ 'cpfcnpj' => $nota->clienteCnpj ], [ 'nome' => $nota->clienteNome ])->idpessoa;
                $notaBD = SimFrete\NotaFiscal::create([
                    'serie' => $nota->nfSerie,
                    'numero' => $nota->nfNumero,
                    'emissao' => $nota->nfEmissao,
                    'entrega' => @$nota->nfEntrega,
                    'chave' => @$nota->nfChave,
                    'prev_entrega' => @$nota->nfPrevEntrega,
                    'valor' => $nota->nfValor,
                    'peso_bruto' => floatval(@$nota->pesoBrutoKg),
                    'peso_liquido' => floatval(@$nota->pesoLiqKg),
                    'volume' => floatval(@$nota->volumeM3),
                    'qtd_volumes' => floatval(@$nota->quantidadeVolumes),
                    'idorigem' => $idorigem,
                    'iddestino' => $iddestino,
                    'idemitente' => $idemitente,
                    'iddestinatario' => $iddestinatario,
                    'valor_frete_previsto' => floatval(@$nota->valorPrevisto),
                    'valor_frete_cobrado' => floatval(@$nota->valorCobrado),
                    'valor_frete_aprovado' => floatval(@$nota->valorAprovado)
                ]);
            }
            //Vincula ocorrencias
            foreach ($nota->ocorrencias as $ocorrencia) {
                SimFrete\Ocorrencia::firstOrCreate([ 'idocorrenciaext' => $ocorrencia->id ], [
                    'codigo' => @$ocorrencia->codigo ?? '   ',
                    'tipo' => $ocorrencia->tipo,
                    'descricao' => @$ocorrencia->descricao ?? ' ',
                    'observacoes' => @$ocorrencia->observacoes,
                    'datahora' => $ocorrencia->dataOcorrencia,
                    'idnota' => $notaBD->idnota
                ]);
            }

            //Vinculo NF <--> Transporte
            foreach((array)@$nota->documentosTransporte as $transp) {
                if ($docT = SimFrete\DocTransporte::where('chave', @$transp->ctcChave)->orWhere(function($q) use($transp){
                    $q->where('numero', @$transp->ctcNumero);
                    $q->where('serie', @$transp->ctcSerie);
                })->first()) {
                    SimFrete\DocTransporteNF::firstOrCreate([
                        'iddoc' => $docT->iddoc,
                        'idnota' => $notaBD->idnota
                    ]);
                }
            }
        }
    }

    /**
     * Importa Notas de transporte e tenta vincular às notas fiscais
     */
    private function importaNotasTransporte() {
        $http = new Client([ 'base_uri' => config('simfrete.url') ]);
        $body = config('simfrete.credenciais');
        if (!@$this->params['faturaNumero'] && !@$this->params['cteNumero']) {
            $diaini = Carbon::create($this->params['data']);
            $body['ctcEmissaoDe'] = $diaini->toIso8601String();
            $body['ctcEmissaoAte'] = $diaini->addDays(1)->subMinute()->toIso8601String();
        } else {
            $body = array_merge($body, $this->params);
        }
        
        $docsTransp = json_decode($http->request('POST', 'DocumentoTransporteService/consultar', [
            'verify' => false,
            RequestOptions::JSON => $body
        ])->getBody());
        foreach ((array)@$docsTransp->resultados  as $doc) {
            $idmodal = @$doc->modal ? SimFrete\Modal::firstOrCreate(['descricao' => $doc->modal])->idmodal : null;
            $idtransportadora = SimFrete\Pessoa::firstOrCreate([ 'cpfcnpj' => $doc->fornecedorCnpj ], [ 'nome' => $doc->fornecedorNome ])->idpessoa;
            $idremetente = SimFrete\Pessoa::firstOrCreate([ 'cpfcnpj' => $doc->remetenteCnpj ], [ 'nome' => 'MEDLIVE' ])->idpessoa;
            $iddestinatario = SimFrete\Pessoa::firstOrCreate([ 'cpfcnpj' => $doc->destinatarioCnpj ], [ 'nome' => $doc->destinatarioNome ])->idpessoa;
            $idconsignatario = @$doc->consignatarioCnpj && @$doc->consignatarioNome ? SimFrete\Pessoa::firstOrCreate([ 'cpfcnpj' => $doc->consignatarioCnpj ], [ 'nome' => $doc->consignatarioNome ])->idpessoa : null;
            $idrecebedor = @$doc->recebedorCnpj && @$doc->recebedorNome ? SimFrete\Pessoa::firstOrCreate([ 'cpfcnpj' => $doc->recebedorCnpj ], [ 'nome' => $doc->recebedorNome ])->idpessoa : null;
            $idorigem = SimFrete\Localidade::firstOrCreate([ 'nome' => tirarAcentos($doc->origemLocalidade), 'uf' => $doc->origemUf ])->idlocalidade;
            $iddestino = SimFrete\Localidade::firstOrCreate([ 'nome' => tirarAcentos($doc->destinoLocalidade), 'uf' => $doc->destinoUf ])->idlocalidade;
            $docBD = SimFrete\DocTransporte::updateOrCreate([
                'numero' => $doc->ctcNumero,
                'idtransportadora' => $idtransportadora
            ],[
                'serie' => $doc->ctcSerie,
                'emissao' => $doc->ctcEmissao,
                'valor' => $doc->ctcValor,
                'chave' => @$doc->ctcChave,
                'total_calc' => floatval(@$doc->totalCalculado),
                'total_aprov' => floatval(@$doc->totalAprovado),
                'base_iss' => floatval(@$doc->baseIssqn),
                'aliq_iss' => floatval(@$doc->aliquotaIssqn),
                'valor_iss' => floatval(@$doc->valorIssqn),
                'base_icms' => floatval(@$doc->baseIcms),
                'aliq_icms' => floatval(@$doc->aliquotaIcms),
                'valor_icms' => floatval(@$doc->valorIcms),
                'tipo_frete' => $doc->tipoFrete == 'C' ? 'CIF' : 'FOB',
                'idmodal' => $idmodal,
                'idremetente' => $idremetente,
                'iddestinatario' => $iddestinatario,
                'idconsignatario' => $idconsignatario,
                'idrecebedor' => $idrecebedor,
                'idorigem' => $idorigem,
                'iddestino' => $iddestino,
                'cfop' => @$doc->cfop,
                'codigo_imposto' => strval(@$doc->codigoImpostoErp),
                'situacao' => strval(@$doc->documentoTransporteSituacao),
                'situacao_datahora' => strval(@$doc->dataHoraSituacao)
            ]);
            foreach((array)@$doc->notasFiscais as $nota) {
                if ($notaBD = SimFrete\NotaFiscal::where('chave', @$nota->nfChave)->where(function($q) use($nota){
                    $q->where('numero', @$nota->nfNumero);
                    $q->where('serie', @$nota->nfSerie);
                })->first()) {
                    SimFrete\DocTransporteNF::firstOrCreate([
                        'iddoc' => $docBD->iddoc,
                        'idnota' => $notaBD->idnota
                    ]);
                }
            }

            if (@$this->params['faturaNumero']) {
                $fatura = SimFrete\Fatura::where('faturaNumero', $this->params['faturaNumero'])->first();
                if ($fatura) {
                    SimFrete\DocTransporteFatura::firstOrCreate(['iddoc' => $docBD->iddoc, 'idfatura' => $fatura->id]);
                }
            }
        }
    }

    /**
     * Importa Notas de transporte e tenta vincular às notas fiscais
     */
    private function importaFaturas() {
        $http = new Client([ 'base_uri' => config('simfrete.url') ]);
        $diaini = Carbon::create($this->params['data']);

        $body = config('simfrete.credenciais');
        $body['dataDe'] = $diaini->format('Y-m-d');
        $body['dataAte'] = $diaini->format('Y-m-d');
        $body['dataTipo'] = 'ALTERACAO';

        $faturas = json_decode($http->request('POST', 'FaturaService/consultar', [
            'verify' => false,
            RequestOptions::JSON => $body
        ])->getBody());
        foreach ((array)@$faturas->resultado  as $fatura) {
            DB::transaction(function() use($fatura) {
                $idtransportadora = SimFrete\Pessoa::firstOrCreate([ 'cpfcnpj' => $fatura->transportadoraCnpj ], [ 'nome' => $fatura->transportadoraNome ])->idpessoa;
                $faturaDB = SimFrete\Fatura::updateOrCreate([
                    'faturaNumero' => $fatura->faturaNumero
                ],[
                    'emissao' => $fatura->emissao,
                    'vencimento' => $fatura->vencimento,
                    'vencimentoOriginal' => $fatura->vencimentoOriginal,
                    'transportadoraCnpj' => $fatura->transportadoraCnpj,
                    'transportadoraNome' => $fatura->transportadoraNome,
                    'valorCobrado' => $fatura->valorCobrado,
                    'valorAprovado' => $fatura->valorAprovado,
                    'valorAprovadoFatura' => $fatura->valorAprovadoFatura,
                    'valorCalculado' => $fatura->valorCalculado,
                    'faturaSituacao' => $fatura->faturaSituacao,
                    'tipoPagamento' => $fatura->tipoPagamento,
                    'aprovacaoUsuario' => $fatura->aprovacaoUsuario,
                    'aprovacaoDataHora' => $fatura->aprovacaoDataHora,
                    'idtransportadora' => $idtransportadora
                ]);

                foreach((array)@$fatura->documentosTransporte as $doc) {
                    $transportadora = SimFrete\Pessoa::where([ 'cpfcnpj' => $doc->fornecedorCnpj])->first();
                    IntegracaoSimFreteJob::dispatch('importar_docs_transporte', [
                        'ctcNumero' => $doc->ctcNumero,
                        'fornecedorCnpj' => $doc->fornecedorCnpj,
                        'faturaNumero' => $fatura->faturaNumero
                    ])->onQueue('integracao_simfrete');
                }
            });
        }
    }

    /**
     * Ajusta documentos de fautras
     */
    private function ajustaFaturas() {
        $docsPendentes = SimFrete\DocTransporte::whereNull('chave')
            ->join('simfrete_pessoas', 'simfrete_pessoas.idpessoa', 'simfrete_docstransporte.idtransportadora')
            ->join('simfrete_docstransporte_faturas', 'simfrete_docstransporte_faturas.iddoc', 'simfrete_docstransporte.iddoc')
            ->join('simfrete_faturas', 'simfrete_faturas.id', 'simfrete_docstransporte_faturas.idfatura')
            ->select('simfrete_docstransporte.numero','simfrete_faturas.faturaNumero','simfrete_pessoas.cpfcnpj')
            ->get();
        foreach ($docsPendentes as $doc) {
            IntegracaoSimFreteJob::dispatch('importar_docs_transporte', [
                'ctcNumero' => $doc->numero,
                'fornecedorCnpj' => $doc->cpfcnpj,
                'faturaNumero' => $doc->faturaNumero
            ])->onQueue('integracao_simfrete');
        }
    }
}
