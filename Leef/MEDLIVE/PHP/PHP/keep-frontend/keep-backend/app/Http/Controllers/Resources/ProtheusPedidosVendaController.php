<?php

namespace App\Http\Controllers\Resources;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

use App\Models\Protheus\SC5;
use App\Models\Protheus\SC9;
use App\Models\CRM\NucleoVendedor;

class ProtheusPedidosVendaController extends ResourceController {
    protected $model = SC5::class;

    public function posicao(Request $request) {
        $result = collect();
        $request->validate([
            'dataini' => 'required|date',
            'datafim' => 'required|date'
        ]);
        $posicao = SC5::posicao(null, $request->dataini, $request->datafim, $request->get('segmento', ''));
        $bloqueadosFin = SC5::posicaoBloqueados($request->dataini, $request->datafim);
        foreach($posicao as $pedido) {
            $result->push([
                'pedido' => $pedido->C6_NUM,
                'emissao' => $pedido->EMISSAO,
                'cliente' => trim($pedido->C5_MNOME),
                'cidade' => trim($pedido->A1_MUN),
                'vendedor' => trim($pedido->C5_MNVEND),
                'wms' => strlen(trim($pedido->C9_TESTE)) > 1 && !($pedido->A1_SATIV1 == "000001"),
                'naofaturado' => 0,
                'faturando' => 0,
                'faturado' => 0,
                'total' => 0,
                'perc_mc' => 0
            ]);
        }
        return resposta($result, false, 'Consulta realizada!');
    }

    public function buscaOrdem(Request $request) {
        $request->validate([
            'ordem' => 'required'
        ]);
        $ordem = substr($request->ordem, 4, 6);
        $pedido = substr($request->ordem, -6);
        $dados = SC9::where(['C9_FILIAL' => '0101', 'C9_ORDSEP' => $ordem, 'C9_PEDIDO' => $pedido])
            ->select('C9_FILIAL','C9_PRODUTO','C9_LOTECTL','C9_QTDLIB','C9_PEDIDO')->get();
        return resposta($dados, false, 'Consulta realizada!');
    }

    /**
     * Pedidos Bloqueados
     */
    public function pedidosBloqueados(Request $request) {
        $vendedores = [];
        if ($request->filled('vendedor')) {
            $vendedores = [$request->vendedor];
        } elseif ($request->filled('nucleo')) {
            $v = NucleoVendedor::where('idnucleo', $request->nucleo);
            $vendedores = $v->pluck('codigo_protheus');
        } else {
            $vendedores = auth()->user()->vendedor ? [auth()->user()->vendedor] : [];
        }
        $results = [];
        if (count($vendedores) > 0) {
            //Regra
            $regras = SC5::where(['C5_BLQ' => '1'])
                ->where(function($q) use($vendedores) {
                    $q->whereIn('C5_VEND1', $vendedores);
                    $q->orWhereIn('C5_VEND2', $vendedores);
                }) 
                ->select('C5_NUM','C5_CLIENTE','C5_LOJACLI','C5_FILIAL')
                ->numNF()
                ->doesntHave('SC9')
                ->whereHas('SA1', function($q) { $q->where('A1_SATIV1', '000002'); })
                ->with(['itens:C6_FILIAL,C6_NUM,C6_VALOR','cliente:A1_FILIAL,A1_COD,A1_LOJA,A1_NOME'])
                ->get();
            $results['regra'] = $regras;
            
            //Financeiro
            $fin = SC5::where(function($q) use($vendedores) {
                    $q->where('C5_VEND1', $vendedores);
                    $q->orWhere('C5_VEND2', $vendedores);
                }) 
                ->select('C5_NUM','C5_CLIENTE','C5_LOJACLI','C5_FILIAL')
                ->numNF()
                ->whereHas('SC9', function($query){ $query->whereNotIn('C9_BLCRED', ['','10']); })
                ->whereHas('SA1', function($q) { $q->where('A1_SATIV1', '000002'); })
                ->with(['itens:C6_FILIAL,C6_NUM,C6_VALOR','cliente:A1_FILIAL,A1_COD,A1_LOJA,A1_NOME'])
                ->get();
            $results['financeiro'] = $fin;

            //Spark
            $sep = SC5::where(function($q) use($vendedores) {
                    $q->where('C5_VEND1', $vendedores);
                    $q->orWhere('C5_VEND2', $vendedores);
                }) 
                ->select('C5_NUM','C5_CLIENTE','C5_LOJACLI','C5_FILIAL')
                ->numNF()
                ->whereHas('SC9', function($query){ $query->where('C9_BLWMS', '03')->where('C9_NFISCAL', ''); })
                ->whereHas('SA1', function($q) { $q->where('A1_SATIV1', '000002'); })
                ->with(['itens:C6_FILIAL,C6_NUM,C6_VALOR','cliente:A1_FILIAL,A1_COD,A1_LOJA,A1_NOME'])
                ->get();
            $results['separacao'] = $sep;

            return resposta($results, false, 'Consulta realizada!');
        } else {
            return resposta(null, true, 'Usuário não é vendedor');
        }
    }
}
