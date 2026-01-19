<?php

namespace App\Jobs;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use Carbon\Carbon;
use Phpml\Regression\LeastSquares;
use Log;

use App\Models\Integracao;
use App\Models\IA\Demandas\DemandaHistorico;
use App\Models\IA\Demandas\Demanda;
use App\Models\IA\Demandas\DemandaPredicao;
use App\Models\IA\Demandas\DemandaPredicaoMes;
use App\Models\Protheus\SD2;
use App\Models\Protheus\SD1;
use App\Models\Protheus\SB1;
use App\Models\Protheus\SB2;
use App\Models\Protheus\BI_FATURAMENTO;
use App\Models\IA\Fabricante;
use App\Models\IA\Produto;

class IADemandasJob implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    private $alvo;
    private $data;

    /**
     * Create a new job instance.
     *
     * @return void
     */
    public function __construct($alvo, $data) {
        $this->alvo = $alvo;
        $this->data = Carbon::create($data);
    }

    /**
     * Execute the job.
     *
     * @return void
     */
    public function handle() {
        switch ($this->alvo) {
            case 'historico': $this->carregaHistorico(); break;
            case 'posicao': $this->carregarPosicao(); break;
            case 'predicao': $this->carregarPredicao(); break;
            case 'predicao_mes': $this->carregarPredicao(); break;
        }
    }


    private function carregaHistorico() {
        $integracao = Integracao::firstOrCreate(['origem' => 'protheus', 'destino' => 'intranet', 'alvo' => 'demanda_historico'],['ultima' => '2020-01-01']);
        //Parametriza a janela de integração
        $ultima = Carbon::create($integracao->ultima);
        $dtini = Carbon::create($integracao->ultima);
        $dtfim = $this->data;
        $arrayMeses = [];
        while ($dtini->lte($dtfim)) {
            array_push($arrayMeses, $dtini->format('Ym'));
            $dtini->addMonth();
        }
        //Laço para cada produto
        foreach ($produtos = SB1::select('B1_FILIAL','B1_COD','B1_MCODF','B1_LOJFAB','B1_MFABR','B1_UM','B1_LOCPAD','B1_DESC')->where('B1_FILIAL', '0101')
                ->where('B1_MSBLQL', '<>', '1')->cursor() as $produto) {
            //Vincula produto
            $fab = Fabricante::firstOrCreate([
                'codigo' => $produto->B1_MCODF, 
                'loja' => $produto->B1_LOJFAB
            ], ['nome' => $produto->B1_MFABR]);
            $prod = Produto::updateOrCreate([
                'codigo' => $produto->B1_COD, 
                'filial' => $produto->B1_FILIAL
            ], [
                'descricao' => $produto->B1_DESC,
                'idfabricante' => $fab->idfabricante,
                'unidade' => $produto->BM_DESC
            ]);
            $compras = SD1::where(['D1_FILIAL' => $produto->B1_FILIAL, 'D1_COD' => $produto->B1_COD])
                ->noLock()
                ->whereBetween('D1_EMISSAO', [$ultima->format('Ymd'), $dtfim->format('Ymd')])
                ->whereNotIn('D1_CF', ['1202','2202','1411','2411'])
                ->select('D1_FILIAL','D1_COD','D1_EMISSAO','D1_QUANT','D1_ITEM','D1_VUNIT','D1_TOTAL','D1_NFORI','D1_LOCAL','D1_DOC')
                ->get();
            $devolucoes = SD1::where(['D1_FILIAL' => $produto->B1_FILIAL, 'D1_COD' => $produto->B1_COD])
                ->noLock()
                ->whereBetween('D1_EMISSAO', [$ultima->format('Ymd'), $dtfim->format('Ymd')])
                ->whereIn('D1_CF', ['1202','2202','1411','2411'])
                ->select('D1_FILIAL','D1_COD','D1_EMISSAO','D1_QUANT','D1_ITEM','D1_VUNIT','D1_TOTAL','D1_NFORI','D1_LOCAL','D1_DOC')
                ->get();
            $vendas = SD2::where(['D2_FILIAL' => $produto->B1_FILIAL, 'D2_COD' => $produto->B1_COD])
                ->noLock()
                ->whereBetween('D2_EMISSAO', [$ultima->format('Ymd'), $dtfim->format('Ymd')])
                ->select('D2_FILIAL','D2_COD','D2_QUANT','D2_ITEM','D2_PRUNIT','D2_TOTAL','D2_LOCAL','D2_EMISSAO','D2_DOC')
                ->get();
            //Agrupa compras e vendas por mes
            $vendas = $vendas->groupBy([function($i) {
                return substr($i->D2_EMISSAO, 0, 6);
            }, 'D2_LOCAL']);
            $compras = $compras->groupBy(function($i) {
                return substr($i->D1_EMISSAO, 0, 6);
            });
            //Percorre array de datas e registra historico
            foreach ($arrayMeses as $mesAno) {
                $mes = substr($mesAno, -2);
                $ano = substr($mesAno, 0, 4);
                //Verifica se tem vendas no mesAno
                if ($vendasMes = $vendas->get($mesAno, false)) {
                    foreach ($vendasMes as $armazem => $notas) {
                        //Monta devoluções
                        $quantDevolucao = 0;
                        $valorDevolucao = 0;
                        $nfsDevolucao = [];
                        foreach ($notas as $nota) {
                            if ($notaDev = $devolucoes->firstWhere(['D1_ITEM' => $nota->D2_ITEM, 'D1_NFORI' => $nota->D2_DOC])){
                                $quantDevolucao += $notaDev->D1_QUANT;
                                $valorDevolucao += $notaDev->D1_TOTAL;
                                array_push($nfsDevolucao, $notaDev->D1_DOC);
                            }
                        }
                        //
                        DemandaHistorico::updateOrCreate([
                            'ano' => $ano,
                            'mes' => $mes,
                            'armazem' => strval($armazem),
                            'idproduto' => $prod->idproduto
                        ], [
                            'quantidade_venda' => $notas->sum('D2_QUANT'),
                            'valor_venda' => $notas->sum('D2_TOTAL'),
                            'nfs_venda' => $notas->implode('D2_DOC', ','),
                            'quantidade_compra' => $compras->has($mesAno) ? $compras->get($mesAno)->sum('D1_QUANT') : 0,
                            'valor_compra' => $compras->has($mesAno) ? $compras->get($mesAno)->sum('D1_TOTAL') : 0,
                            'nfs_compra' => $compras->has($mesAno) ? $compras->get($mesAno, [])->implode('D1_DOC', ',') : ' ',
                            'quantidade_devolucao' => $quantDevolucao,
                            'valor_devolucao' => $valorDevolucao,
                            'nfs_devolucao' => count($nfsDevolucao) > 0 ? implode(',', $nfsDevolucao) : ' '
                        ]);   
                    }
                } else {
                    DemandaHistorico::updateOrCreate([
                        'ano' => $ano,
                        'mes' => $mes,
                        'armazem' => strval($produto->B1_LOCPAD),
                        'idproduto' => $prod->idproduto
                    ], [
                        'quantidade_venda' => 0,
                        'valor_venda' => 0,
                        'nfs_venda' => '',
                        'quantidade_compra' => $compras->has($mesAno) ? $compras->get($mesAno)->sum('D1_QUANT') : 0,
                        'valor_compra' => $compras->has($mesAno) ? $compras->get($mesAno)->sum('D1_TOTAL') : 0,
                        'nfs_compra' => $compras->has($mesAno) ? $compras->get($mesAno)->implode('D1_DOC', ',') : '',
                        'quantidade_devolucao' => 0,
                        'valor_devolucao' => 0,
                        'nfs_devolucao' => ''
                    ]);   
                }
            }
        }        
    }

    private function carregarPosicao() {
        foreach ($produtos = SB1::select('B1_FILIAL','B1_COD','B1_MCODF','B1_LOJFAB','B1_MFABR','B1_UM','B1_LOCPAD','B1_DESC','B1_POSIPI','B1_UCOM','B1_UVLRC')->where('B1_FILIAL', '0101')->where('B1_MSBLQL', '<>', '1')->cursor() as $produto) {
            if ($sb2 = SB2::where(['B2_FILIAL' => $produto->B1_FILIAL, 'B2_COD' => $produto->B1_COD])->first()) {
                $fab = Fabricante::firstOrCreate([
                    'codigo' => $produto->B1_MCODF, 
                    'loja' => $produto->B1_LOJFAB
                ], ['nome' => $produto->B1_MFABR]);
                $prod = Produto::updateOrCreate([
                    'codigo' => $produto->B1_COD, 
                    'filial' => $produto->B1_FILIAL
                ], [
                    'descricao' => $produto->B1_DESC,
                    'idfabricante' => $fab->idfabricante,
                    'unidade' => $produto->BM_DESC
                ]);
                $demanda = Demanda::updateOrCreate(['idproduto' => $prod->idproduto], [
                    'pos_ipi' => $produto->B1_POSIPI,
                    'valor' => floatval(@$sb2->B2_VATU1),
                    'saldo' => floatval(@$sb2->B2_QATU),
                    'qtd_enderecar' => floatval(@$sb2->B2_QACLASS),
                    'qtd_entrada_prev' => floatval(@$sb2->B2_SALPEDI),
                    'qtd_pedido_venda' => floatval(@$sb2->B2_QPEDVEN),
                    'qtd_reserva' => floatval(@$sb2->B2_RESERVA),
                    'saldo_disponivel' => floatval(@$sb2->B2_QATU) - floatval(@$sb2->B2_QACLASS) - floatval(@$sb2->B2_QEMP),
                    'valor_disponivel' => floatval(@$sb2->B2_VATU1) - (floatval(@$sb2->B2_CM1) * floatval(@$sb2->B2_QACLASS)),
                    'ultima_compra' => trim($produto->UCOM) <> '' ? date('Y-m-d', strtotime($produto->B1_UCOM)) : null,
                    'vlr_ult_compra' => floatval(@$produto->UVLRC)
                ]);
                //Monta sugestão
                $dia = Carbon::now()->subMonths(6);
                $media = DemandaHistorico::where('idproduto', $prod->idproduto)->orderByDesc('iddemanda_hist')->limit(1)->avg('quantidade_venda');
                $demanda->sugestao_compra = (($media - $demanda->saldo)/30) * 30;
                $demanda->save();
            } 
        }
    }

    private function carregarPredicao(){
        $database = clone $this->data;
        $query = SB1::where('B1_MSBLQL', '2')->where('B1_FILIAL', '0101')->select('R_E_C_N_O_','B1_COD','B1_FILIAL');
        foreach ($query->cursor() as $produto) {
            $iaProd = Produto::where(['codigo' => $produto->B1_COD, 'filial' => $produto->B1_FILIAL])->first();
            $vendas = BI_FATURAMENTO::where('CodProduto', $produto->B1_COD)->select('CodProduto','DataEmissao','Qtde','VlrUnitario')->get();
            if ($vendas->count() <= 10) continue;
            $targets = [];
            $samples = [];
            $vendas->map(function($item) use (&$targets, &$samples){
                array_push($samples, [
                    intval(substr($item->DataEmissao, 0, 4)),
                    intval(substr($item->DataEmissao, 5, 2)),
                    intval(substr($item->DataEmissao, 8, 2))
                ]);
                array_push($targets, intval($item->Qtde));
            });
            try {
                $regression = new LeastSquares();
                $regression->train($samples, $targets);
                if ($this->alvo == 'predicao') {
                    $database->addDays(15);
                    $r15 = round($regression->predict([$database->year, $database->month, $database->day]));
                    $database->addDays(15);
                    $r30 = round($regression->predict([$database->year, $database->month, $database->day]));
                    $database->addDays(15);
                    $r45 = round($regression->predict([$database->year, $database->month, $database->day]));
                    $database->addDays(15);
                    $r60 = round($regression->predict([$database->year, $database->month, $database->day]));
    
                    $database = clone $this->data;;
                    DemandaPredicao::updateOrCreate(
                        [ 'recno_sb1' => $produto->R_E_C_N_O_ ],
                        [ 'idproduto' => @$iaProd->idproduto, 'regressao_15' => $r15, 'regressao_30' => $r30, 'regressao_45' => $r45, 'regressao_60' => $r60 ]
                    );
                } else if ($this->alvo == 'predicao_mes') {
                    $database->addMonth();
                    $r1m = round($regression->predict([$database->year, $database->month, 1]));
                    $database->addMonth();
                    $r2m = round($regression->predict([$database->year, $database->month, 1]));
                    $database->addMonth();
                    $r3m = round($regression->predict([$database->year, $database->month, 1]));
                    $database->addMonth();
                    $r4m = round($regression->predict([$database->year, $database->month, 1]));
                    $database->addMonth();
                    $r5m = round($regression->predict([$database->year, $database->month, 1]));
                    $database->addMonth();
                    $r6m = round($regression->predict([$database->year, $database->month, 1]));
    
                    $database = clone $this->data;
    
                    DemandaPredicaoMes::updateOrCreate(
                        [ 'ano' => $database->year, 'mes' => $database->month, 'recno_sb1' => $produto->R_E_C_N_O_ ],
                        [ 'idproduto' => @$iaProd->idproduto, 'regressao_1' => $r1m, 'regressao_2' => $r2m, 'regressao_3' => $r3m, 'regressao_4' => $r4m, 'regressao_5' => $r5m, 'regressao_6' => $r6m ] 
                    );
                }
            } catch (\Exception $ex) {
                Log::error('Erro Integração DeamndasPredicao:' . $ex->getMessage());
                continue;
            }
        }
    }
}
