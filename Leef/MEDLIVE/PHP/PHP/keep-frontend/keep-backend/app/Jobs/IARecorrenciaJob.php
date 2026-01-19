<?php

namespace App\Jobs;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use Carbon\Carbon;
use Mail;

use App\Models\Integracao;
use App\Models\Protheus\BI_FATURAMENTO;
use App\Models\IA\Recorrencia\Metrica;
use App\Models\IA\Cliente;
use App\Models\IA\Produto;
use App\Models\IA\Recorrencia\Vendedor;
use App\Models\IA\Fabricante;
use App\Models\IA\Recorrencia\Segmento;
use App\Models\IA\Recorrencia\Email;
use App\Models\IA\Recorrencia\Interacao;
use App\Mail\RecorrenciaMail;
use App\Mail\RelatorioRecorrenciaMail;

class IARecorrenciaJob implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    private $funcao;
    private $data;

    public $tries = 2;
    public $timeout = 14400;
    /**
     * Create a new job instance.
     *
     * @return void
     */
    public function __construct($data, $funcao = null) {
        $this->funcao = $funcao;
        $this->data = $data;
    }

    /**
     * Execute the job.
     *
     * notas@return void
     */
    public function handle() {
        switch ($this->funcao) {
            case 'metricas': $this->metricas(); break;
            case 'emails': $this->emails(); break;
            case 'atualiza': $this->atualizaPerfil(); break;
            case 'relatorio_semanal': $this->relatorio(); break;
            default: 
                $this->metricas();
                $this->emails();
                break;
        }
    }

    /**
     * Carrega tabela de métricas
     */
    private function metricas() {
        $integracao = Integracao::firstOrCreate(['origem' => 'bi_faturamento', 'destino' => 'intranet', 'alvo' => 'recorrencia'],['ultima' => '2000-01-01']);
        foreach (BI_FATURAMENTO::whereDate('DataEmissao', '=', $this->data)->orderBy('DataEmissao')->orderBy('CodCliente')->orderBy('Loja')->orderBy('CodProduto')->cursor() as $item) {
            $emissao = Carbon::createFromDate($item->Ano, $item->Mes, $item->Dia);
            $cliente = Cliente::firstOrCreate(['codigo' => $item->CodCliente, 'loja' => $item->Loja ], ['nome' => $item->Cliente, 'telefone' => $item->cliente->A1_TEL, 'contato' => $item->cliente->A1_CONTATO ]);
            $produto = Produto::updateOrCreate(['codigo' => preg_replace('/\D/', '', $item->CodProduto), 'filial' => '0101'], ['descricao' => $item->Produto, 'classe' => $item->Classe]);
            $vendedorProtheus = $cliente->clienteProtheus->vendedor;
            if ($vendedorProtheus) {
                $vendedor = Vendedor::firstOrCreate(['codigo' => $vendedorProtheus->A3_COD], ['nome' => $vendedorProtheus->A3_NOME]);
            }
            if ($item->CodFabricante && $item->LojaFabricante) {
                $fabricante = Fabricante::firstOrCreate(['codigo' => $item->CodFabricante, 'loja' => $item->LojaFabricante], ['nome' => $item->Fabricante]);
            }
            $segmento = Segmento::firstOrCreate(['descricao' => $item->Segmento]);

            $novo = new Metrica();
            $novo->fill([
                'data' => $item->DataEmissao,
                'idcliente' => $cliente->idcliente,
                'idproduto' => $produto->idproduto,
                'idfabricante' => $fabricante->idfabricante ?? null,
                'idvendedor' => $vendedor->idvendedor ?? null,
                'idsegmento' => $segmento->idsegmento ?? null,
                'maior_dia' => $emissao->day,
                'maior_semana' => $emissao->weekOfMonth,
                'maior_quinzena' => $emissao->day <= 15 ? 1 : 2,
                'maior_dia_semana' => $emissao->dayOfWeekIso
            ]);
            $anteriores = Metrica::where(['idcliente' => $cliente->idcliente, 'idproduto' => $produto->idproduto])->get();
            //Monta timeline [dia => idmetrica ?? null] se tiver anteriores, senão apenas registra
            if ($anteriores->count() > 0) {
                $ultimo = $anteriores->last();
                $ultimadata = Carbon::createFromDate($ultimo->data);
                //Adiciona novo a lista de anteriores e começa preenchimento deste
                $anteriores->push($novo);
                $novo->ult_compra = $ultimo->data;
                $novo->dias_ult_compra = $emissao->diffInDays($ultimadata);
                $novo->media_dias_compra = $anteriores->sum('dias_ult_compra') / $anteriores->count();

                $aux = $anteriores->countBy('maior_dia');
                $novo->maior_dia = $aux->sort()->keys()->last();
                $novo->freq_maior_dia = ($aux->max() / $aux->sum()) * 100;

                $aux = $anteriores->countBy('maior_dia_semana');
                $novo->maior_dia_semana = $aux->sort()->keys()->last();
                $novo->freq_maior_dia_semana = ($aux->max() / $aux->sum()) * 100;

                $aux = $anteriores->countBy('maior_semana');
                $novo->maior_semana = $aux->sort()->keys()->last();
                $novo->freq_maior_semana = ($aux->max() / $aux->sum()) * 100;

                $aux = $anteriores->countBy('maior_quinzena');
                $novo->maior_quinzena = $aux->sort()->keys()->last();
                $novo->freq_maior_quinzena = ($aux->max() / $aux->sum()) * 100;

                if ($novo->media_dias_compra <= 7) {
                    $novo->perfil = 'Semanal';
                } else if ($novo->media_dias_compra > 7 && $novo->media_dias_compra <= 30) {
                    $novo->perfil = 'Quinzenal';
                } else if ($novo->media_dias_compra > 30 && $novo->media_dias_compra <= 45) {
                    $novo->perfil = 'Mensal';
                } else {
                    $novo->perfil = 'SPI';
                }

                //Seta valor faturamento no item novo para fazer a media com os anteriores
                $novo->ticket_medio = $item->Faturamento;
                $novo->ticket_medio = $anteriores->avg('ticket_medio'); 

                $novo->qtd_media = $item->Qtde;
                $novo->qtd_media = $anteriores->avg('qtd_media'); 

                $meses = $emissao->diffInMonths($ultimadata);
                if ($meses == 0) {
                    $novo->freq_compras_mes = 1;
                } else {
                    $novo->freq_compras_mes = $anteriores->count() / $meses;
                }
                $novo->origem = 'base';
                $novo->save();
            } else {
                $novo->fill([
                    'ult_compra' => $item->DataEmissao,
                    'dias_ult_compra' => 0,
                    'media_dias_compra' => 0,
                    'freq_maior_dia' => 100,
                    'freq_maior_dia_semana' => 100,
                    'freq_maior_semana' => 100,
                    'freq_maior_quinzena' => 100,
                    'perfil' => 'SPI',
                    'ticket_medio' => $item->Faturamento,
                    'qtd_media' => $item->Qtde,
                    'freq_compras_mes' => 1,
                    'origem' => 'base'
                ])->save();
            }
        }
        $integracao->ultima = $this->data;
        $integracao->save();
    }

    /**
     * Envia emails
     */
    private function emails() {
        $listaFinal = collect();
        $hoje = Carbon::now();
        $corte = Carbon::now()->subDays(60);
        $metricas = Metrica::whereHas('produto', function($q) {
            $q->where('classe', 'ONCOLOGICOS');
            $q->orWhere(function($s) {
                $s->whereIn('codigo', ['11726','10154','10176','02306','02307','10779','02308','02309','02310','02311','11960','10553','09978','OL 09978','09977','OL 09977','11560','11560P']);
            });
        })->whereDate('data', '>=', $corte)->get();
        
        $candidatos = $metricas->groupBy(function($i) {
            return $i->idcliente . '_' . $i->idproduto;
        });
        foreach ($candidatos as $grupo => $itens) {
            $candidato = $itens->last();
            $data = Carbon::create($candidato->data);
            
            //Ultimo envio de email com esse item
            if (!$ultimoenvio = Email::where([ 'idcliente' => $candidato->idcliente, 'idproduto' => $candidato->idproduto ])->max('envio')) {
                $ultimoenvio = '2000-01-01';
            }
            $ultimoenvio = Carbon::create($ultimoenvio);

            //Aplica as regras
            switch ($candidato->perfil) {
                case 'Semanal': 
                    $ultimoenvio->addWeek();
                    //Ultima compra a mais de 7 dias e ultimo envio de emails a mais de uma semana
                    if ($data->lte(Carbon::now()->subWeek()) && $hoje->gte($ultimoenvio)) {
                        $listaFinal->push($candidato);
                        $this->addCampos($candidato);
                    }
                    break;
                case 'Quinzenal':
                    $ultimoenvio->addDays(15); 
                    // Ultima compra a mais de 15 dias e ultimo envio a mais de 15 dias
                    if ($data->lte(Carbon::now()->subDays(15)) && $hoje->gte($ultimoenvio)) {
                        //Se frequencia da quinzena menor que 70 envia em todas quinzenas senao envia apenas na quinzena do candidato
                        if ($candidato->freq_maior_quinzena <= 70) {
                            $listaFinal->push($candidato);
                            $this->addCampos($candidato);
                        } else if ($hoje->day <= 15 && $candidato->maior_quinzena == 1 || $hoje->day > 15 && $candidato->maior_quinzena == 2){
                            $listaFinal->push($candidato);
                            $this->addCampos($candidato);    
                        }
                    }
                    break;
                default: 
                    $ultimoenvio->addMonth();
                    //Ultima compra a mais de um mes e ultimo envio de emails a mais de um mes
                    if ($data->lte(Carbon::now()->subMonth()) && $hoje->gte($ultimoenvio)) {
                        $listaFinal->push($candidato);
                        $this->addCampos($candidato);
                    }
                    break;
            }
        }
        if ($listaFinal->count() > 0) {
            $message = (new RecorrenciaMail($listaFinal))->onQueue('recorrencia');
            Mail::to(['ti@medlive.com.br','sdebiasi@medlive.com.br','cgomes@medlive.com.br','tsilva@medlive.com.br','pazambuja@medlive.com.br','rarend@medlive.com.br','atelles@medlive.com.br','falves@medlive.com.br'])->queue($message);
        }
    }

    /**
     * Atualiza perfil comparando a ultima compra com a data atual
     */
    private function atualizaPerfil() {
        $integracao = Integracao::firstOrCreate(['origem' => 'intranet', 'destino' => 'intranet', 'alvo' => 'atualiza_recorrencia'],['ultima' => '2000-01-01']);
        $hoje = Carbon::now();
        foreach(Metrica::where('perfil', '<>', 'SPI')->whereDate('data', '<', date('Y-m-d'))->apenasUltimaCompra()->cursor() as $metrica) {
            $anteriores = Metrica::where(['idcliente' => $metrica->idcliente, 'idproduto' => $metrica->idproduto])->get();
            $dias = $hoje->diffInDays($metrica->data);
            $metrica->dias_ult_compra += $dias;
            $metrica->media_dias_compra = ($anteriores->sum('dias_ult_compra') + $dias) / $anteriores->count();
            if ($dias <= 7) {
                $metrica->perfil = 'Semanal';
            } else if ($dias > 7 && $dias <= 30) {
                $metrica->perfil = 'Quinzenal';
            } else if ($dias > 30 && $dias <= 45) {
                $metrica->perfil = 'Mensal';
            } else {
                $metrica->perfil = 'SPI';
            }
            $metrica->origem = 'atualizacao';
            $metrica->save();
        }
        $integracao->ultima = $this->data;
        $integracao->save();
    }

    /**
     * Relatório de interações via email
     */
    private function relatorio() {
        $dados = collect();
        $integracao = Integracao::firstOrCreate(['origem' => 'intranet', 'destino' => 'intranet', 'alvo' => 'relatorio_recorrencia'],['ultima' => '2000-01-01']);
        $interacoes = Interacao::whereDate('created_at', '>', $integracao->ultima)->get()->groupBy(function($i){
            return strval($i->idcliente) . '_' . strval($i->idproduto);
        });
        foreach ($interacoes as $grupo => $itens) {
            $chave = explode('_', $grupo);
            $metrica = Metrica::where(['idcliente' => $chave[0], 'idproduto' => $chave[1]])
                ->orderByDesc('idmetrica')
                ->first();
            
            $metrica->ultimaCompra();
            $dados->push([
                'reg' => $metrica,
                'interacoes' => $itens
            ]);
        }
        $emails = $dados->groupBy('reg.idfabricante');
        foreach ($emails as $idfabricante => $itens) {
            $message = (new RelatorioRecorrenciaMail($itens))->onQueue('recorrencia');
            Mail::to(['ti@medlive.com.br','sdebiasi@medlive.com.br','cgomes@medlive.com.br','tsilva@medlive.com.br','gsantinon@medlive.com.br','pazambuja@medlive.com.br'])->queue($message);
        }
        $integracao->ultima = $this->data;
        $integracao->save();
    }


    /**
     * Adiciona campos extras a metrica
     */
    private function addCampos(Metrica $metrica) {
        $ultimavenda = BI_FATURAMENTO::where(['CodProduto' => $metrica->produto->codigo, 'CodCliente' => $metrica->cliente->codigo, 'Loja' => $metrica->cliente->loja])
            ->orderByDesc('DataEmissao')->first();
        $metrica->ult_vlr_unit = convertNumber(@$ultimavenda->VlrUnitario ?? 0, 'en', 'pt');
        $metrica->ult_qtd = convertNumber(@$ultimavenda->Qtde ?? 0, 'en', 'pt', 0);
    }
}
