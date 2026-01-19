<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Protheus\SC5;
use DB;

class SparkController extends Controller {
    public function posicaoOrdens(Request $request) {
        $ordens = DB::connection('spark')->table('vw_skuwork')->get();
        $pedidos = [];
        $ordens->map(function($i) use(&$pedidos){
            array_push($pedidos, substr($i->externalnumber, -6));
        });
        $result = collect();
        $sc5 = SC5::where('C5_FILIAL', '0101')->whereIn('C5_NUM', $pedidos)
            ->join('SC6010', function($join) {
                $join->on('C5_FILIAL','C6_FILIAL');
                $join->on('C5_NUM', 'C6_NUM');
                $join->on('SC6010.D_E_L_E_T_', '<>', DB::raw("'*'"));
            })
            ->leftJoin('SA1010', function($join) {
                $join->on('C5_CLIENTE','A1_COD');
                $join->on('C5_LOJACLI', 'A1_LOJA');
            })
            ->leftJoin('SA2010', function($join) {
                $join->on('C5_CLIENTE','A2_COD');
                $join->on('C5_LOJACLI', 'A2_LOJA');
            })
            ->selectRaw("C5_FILIAL, C5_NUM, SUM(C6_VALOR) AS VALOR, C5_MAVISO, C5_EMISSAO AS EMISSAO, COALESCE(A1_NOME, A2_NOME) AS CLIENTE, COALESCE(A1_MUN, A2_MUN) AS CIDADE, COALESCE(A1_EST, A2_EST) AS UF")
            ->groupBy('C5_FILIAL','C5_NUM','C5_MAVISO','C5_EMISSAO', 'A1_NOME','A1_MUN','A1_EST','A2_NOME','A2_MUN','A2_EST')
            ->get();
        foreach ($ordens as $ordem) {
            $pedido = substr($ordem->externalnumber, -6);
            $p = $sc5->firstWhere('C5_NUM', $pedido);
            $ordem->aviso = @$p->C5_MAVISO;
            $ordem->pedido = $pedido;
            $ordem->valor = floatval(@$p->VALOR ?? 0);
            $ordem->emissao = $p->EMISSAO;
            $ordem->cliente = $p->CLIENTE;
            $ordem->cidade = $p->CIDADE;
            $ordem->uf = $p->UF;
            $ordem->percatend = number_format(($ordem->pos_atendida / $ordem->totalitens) * 100, 2, ',', '.') . '%';
            $result->push($ordem);
        }
        return resposta($result);
    }
}
