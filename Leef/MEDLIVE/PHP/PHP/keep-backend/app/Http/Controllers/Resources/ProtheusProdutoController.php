<?php

namespace App\Http\Controllers\Resources;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

use App\Models\Protheus\SB1;
use App\Models\Protheus\SF1;
use App\Models\Protheus\SF2;
use App\Models\Spark\ItemData;
use App\Models\Protheus\F2Q;

class ProtheusProdutoController extends ResourceController {
    protected $model = SB1::class;

    public function index(Request $request) {
        $query = $this->applyParameters($request);

        if ($request->filled('nfsaida')) {
            $nota = SF2::find($request->nfsaida);
            if ($nota) {
                $itens = $nota->itens;
                $query->whereIn('B1_COD', $itens->pluck('D2_COD'));
            }
        }

        $resource = $this->fireQuery($request, $query);
        return resposta($resource->toArray());
    }

    public function update(Request $request, $id) {
        if ($model = $this->model::find($id, ['B1_FILIAL','B1_COD','B1_DESC','B1_MFABR','B1_MSBLQL','B1_CODGTIN','B1_UM','B1_CONV','B1_EDICONV','B1_REGMS','R_E_C_N_O_','B1_POSIPI','B1_GRTRIB','B1_CEST','B1_CODBAR','B1_MBASE','B1_VERFIS','B1_VERFAR','B1_MVALIDA','B1_MPORT','B1_MCONTRO'])) {
            if ($request->filled('F2Q_CODANV') || $request->filled('F2Q_MOTISE') || $request->filled('F2Q_REFANV') || $request->filled('F2Q_TIPANV') || $request->filled('F2Q_PMXANV')) {
                $sf2 = F2Q::where('F2Q_PRODUT', $model->B1_COD)->where('F2Q_FILIAL', substr($model->B1_FILIAL, 2, 2))->first();
                $sf2->update($request->all());
            }
            $model->update($request->all());
            return resposta($model, false, 'Atualizado!');
        }
        return resposta($model, true, 'Não atualizado');
    } 

    public function precificador(Request $request) {
        $query = $this->applyParameters($request)->ultimaCompra();
        $query->select('B1_FILIAL','B1_COD','B1_DESC','B1_MCODF','B1_LOJFAB','B1_MFABR','SD1.D1_VUNIT','SD1.D1_VALIPI','SD1.D1_QUANT','SD1.ROWNUM','R_E_C_N_O_',
                        'SD1.D1_PICM','SD1.D1_ALQPIS','SD1.D1_ALQCOF','B1_FATOR','B1_MFPRECO','B1_CUSTD','F4_BASEICM','SD1.D1_ICMSRET','B1_MPCUSOP','B1_MCUSOP2','B1_UM','SD1.D1_ALQIMP6','SD1.D1_ALQIMP5','B1_MPRCMIN');
        $query->selectRaw('B1_CUSTD + (B1_CUSTD * (B1_FATOR / 100)) AS CUSTDFAT');
        $query->PF175();
        $query->where(['B1_FILIAL' => '0101', 'B1_MSBLQL' => '2']);
        $resource = $this->fireQuery($request, $query);
        foreach($resource as $produto) {
            $precoUnitario = 0;
            $precoUnitarioFat = 0;
            $icmsSaida = 0;
            $tpFrete = 0;
            $icmsEntrada = 0;
            $cofinsEntada = 0;
            $cofinsSaida = 0;
            $pisEntrada = 0;
            $pisSaida = 0;
            $ipiEntrada = 0;
            $baseIcms = 0;
            $TipoFrete = '';
            $itemFrete = null;	
            $baseFator = $produto->B1_FATOR / 100;
            $custoOperacional = 12.5;
            $irSaida = 0.64;
            $csllSaida = 0.9;
            $grupoIsento = '001,003,017';
            if ($produto->ROWNUM) {
                $precoUnitario = $produto->D1_VUNIT;
                $precoUnitarioFat = $produto->D1_VUNIT;
                $icmsEntrada = $produto->D1_PICM;
                $pisEntrada = $pisSaida = $produto->D1_ALQIMP6;
                $cofinsEntada = $cofinsSaida = $produto->D1_ALQIMP5;
                $ipiEntrada = $produto->D1_VALIPI / $produto->D1_QUANT;
                if ($ipiEntrada > 0){
                    $baseIcms = 0;
                }else{
                    $baseIcms = $produto->F4_BASEICM;
                }
                if ($baseIcms > 0) {			
                    $calcBaseIcms = $produto->D1_PICM * ($produto->F4_BASEICM / 100);
                    $icmsEntrada = $calcBaseIcms;
                }
                if ((float)$produto->D1_ICMSRET > 0) {
                    $icmsSaida = 0;
                    $icmsEntrada = 0;
                }else{
                    $icmsSaida = 18;
                }
            }
            else{
                $icmsEntrada = 12;
                $icmsSaida = 18;
            }
            $icmsEntradaOrigem = $icmsEntrada;
            $valCustoOperacional2 = "0.0";
            if ($produto->B1_MPCUSOP != 0) 
                $custoOperacional = $produto->B1_MPCUSOP;
            
            if ($produto->B1_MFPRECO == 2){
                $precoUnitario = $produto->B1_CUSTD;
                $precoUnitarioFat = $produto->CUSTDFAT;
                $icmsEntrada = 0;
                $cofinsEntada = 0;
                $pisEntrada = 0;
            }
                    
            $custoOperacional2 = $produto->B1_MCUSOP2;
            $pos = stripos($grupoIsento, trim($produto->B1_GRTRIB));
            if ($pos !== false){
                $icmsSaida = 0;
                $icmsEntrada = 0;
            }

            $outros = $ipiEntrada;
            $precoCusto = $precoUnitario;
            $valorIcmsEntrada =  ($precoCusto * $icmsEntrada) / 100;
            $valorPisEntrada =  ($precoCusto * $pisEntrada) / 100;
            $valorCofinsEntrada =  ($precoCusto * $cofinsEntada) / 100;

            $pv01 =(($precoUnitario + $ipiEntrada) - ($valorIcmsEntrada + $valorPisEntrada + $valorCofinsEntrada)) * (1+$baseFator);
	        // 1 - (PIS + COFINS + CSLL + IR + ICMS + C. OPERAC. + MARGEM PRETENDIDA)
	        $pv02 = 1 - ($pisSaida/100+$cofinsSaida/100+$csllSaida/100+$irSaida/100+$icmsSaida/100+$custoOperacional/100);
            // PRECO DE VENDA
            $precoVenda = $pv01 / $pv02;
            $produto->{'PRECOVENDA'} = $precoVenda;
            
            // valor impostos saida
            $valorPisSaida = ($precoVenda * $pisSaida)/100;
            $valorIcmsSaida = ($precoVenda * $icmsSaida)/100;
            $valorCofinsSaida = ($precoVenda * $cofinsSaida)/100;
            $valorIrSaida = ($precoVenda * $irSaida)/100;
            
            // MARGEM DE CONTRIBUICAO
            $margemContribuicao = ((($precoVenda - ($valorPisSaida + $valorCofinsSaida + $valorIcmsSaida)) - $pv01) / $precoVenda)*100;
            $produto->{'MARGEMCONTRIB'} = $margemContribuicao;
            $produto->{'PRECOCOMPRA'} = $precoUnitario;
        }
        return resposta($resource, false);
    }

    public function kardex(Request $request) {
        $request->validate([
            'codigo' => 'required|exists:protheus.SB1010,B1_COD',
            'filial' => 'required|in:0101,0105',
            'local' => 'required',
            'dataini' => 'required|date',
            'datafim' => 'nullable|date'
        ]);
        $produto = SB1::where(['B1_FILIAL' => $request->filial, 'B1_COD' => $request->codigo])->first();
        $kardexProtheus = $produto->montarKarex($request->dataini, $request->local, $request->get('lote', null), $request->get('datafim', null));
        $kardexSpark = ItemData::montarKardex($produto->B1_COD, $request->dataini, $request->get('lote', null), $request->get('datafim', null));
        return resposta([
            'protheus' => $kardexProtheus,
            'spark' => $kardexSpark
        ]);
    }
}
