<?php

namespace App\Jobs;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use Carbon\Carbon;

use App\Models\Integracao;
use App\Models\Protheus\BI_FATURAMENTO;
use App\Models\IA\Recorrencia\MetricaCliente as Metrica;
use App\Models\IA\Cliente;
use App\Models\IA\Recorrencia\Vendedor;
use App\Models\IA\Fabricante;
use App\Models\IA\Recorrencia\Segmento;

class IARecorrenciaClienteJob implements ShouldQueue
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
            case 'atualiza': $this->atualizaPerfil(); break;
            default: 
                $this->metricas();
                $this->atualizaPerfil();
                break;
        }
    }

    /**
     * Carrega tabela de métricas
     */
    private function metricas() {
        $integracao = Integracao::firstOrCreate(['origem' => 'bi_faturamento', 'destino' => 'intranet', 'alvo' => 'recorrencia_cliente'],['ultima' => '2000-01-01']);
        $stringControle = '';
        foreach (BI_FATURAMENTO::whereDate('DataEmissao', '=', $this->data)->orderBy('DataEmissao')->orderBy('CodCliente')->orderBy('Loja')->cursor() as $item) {
            if ($stringControle == $item->DataEmissao . $item->CodCliente . $item->Loja) {
                continue;
            }
            $stringControle = $item->DataEmissao . $item->CodCliente . $item->Loja;
            $emissao = Carbon::createFromDate($item->Ano, $item->Mes, $item->Dia);
            $cliente = Cliente::firstOrCreate(['codigo' => $item->CodCliente, 'loja' => $item->Loja ], ['nome' => $item->Cliente, 'telefone' => $item->cliente->A1_TEL, 'contato' => $item->cliente->A1_CONTATO ]);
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
                'idfabricante' => $fabricante->idfabricante ?? null,
                'idvendedor' => $vendedor->idvendedor ?? null,
                'idsegmento' => $segmento->idsegmento ?? null,
                'maior_dia' => $emissao->day,
                'maior_semana' => $emissao->weekOfMonth,
                'maior_quinzena' => $emissao->day <= 15 ? 1 : 2,
                'maior_dia_semana' => $emissao->dayOfWeekIso
            ]);
            $anteriores = Metrica::where(['idcliente' => $cliente->idcliente])->get();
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
     * Atualiza perfil comparando a ultima compra com a data atual
     */
    private function atualizaPerfil() {
        $integracao = Integracao::firstOrCreate(['origem' => 'intranet', 'destino' => 'intranet', 'alvo' => 'atualiza_recorrencia_cliente'],['ultima' => '2000-01-01']);
        $hoje = Carbon::now();
        foreach(Metrica::where('perfil', '<>', 'SPI')->whereDate('data', '<', date('Y-m-d'))->apenasUltimaCompra()->cursor() as $metrica) {
            $anteriores = Metrica::where(['idcliente' => $metrica->idcliente])->get();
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
}
