<?php

namespace App\Http\Controllers\Pages;

use Illuminate\Http\Request;
use DB;

class ComprasPredicaoController extends PageController {
    
    public function predicao(Request $request) {
        $request->validate([
            'giro' => 'required|integer',
            'dias' => 'required|integer'
        ]);

        $query = DB::table('vw_predicao_compra');
        if ($request->get('produto')) {
            $query->where('CODIGO', $request->produto);
        }
        if ($request->get('fabricante')) {
            $query->whereIn('COD_FAB', $request->fabricante);
        }
        if ($request->get('classe')) {
            $query->whereIn('CODCLASSE', $request->classe);
        }
        if ($request->get('grupo')) {
            $query->whereIn('CODGRUPO', $request->grupo);
        }
        if ($request->get('tipo')) {
            $query->whereIn('CODTIPO', $request->tipo);
        }
        if ($request->get('comprador')) {
            $query->where('COMPRADOR', $request->comprador);
        }

        $dados = $query->get();

        $dados->transform(function($item) use($request){
            switch ($request->dias) {
                case 7: 
                    $item->{'PREDICAO'} = (@$item->ESTOQUE + $item->PED_COMPRA)-(($request->giro * $item->QTD_MEDIA_7) + $item->RESERVA + $item->PED_VENDA); 
                    $item->{'COBERTURA'} = $item->QTD_MEDIA_7 > 0 ? intval(@$item->ESTOQUE / $item->QTD_MEDIA_7) : '';
                    break;
                case 15: 
                    $item->{'PREDICAO'} = (@$item->ESTOQUE + $item->PED_COMPRA)-(($request->giro * $item->QTD_MEDIA_15) + $item->RESERVA + $item->PED_VENDA); 
                    $item->{'COBERTURA'} = $item->QTD_MEDIA_15 > 0 ? intval(@$item->ESTOQUE / $item->QTD_MEDIA_15) : '';
                    break;
                case 30: 
                    $item->{'PREDICAO'} = (@$item->ESTOQUE + $item->PED_COMPRA)-(($request->giro * $item->QTD_MEDIA_30) + $item->RESERVA + $item->PED_VENDA); 
                    $item->{'COBERTURA'} = $item->QTD_MEDIA_30 > 0 ? intval(@$item->ESTOQUE / $item->QTD_MEDIA_30) : '';
                    break;
                default: 
                    $item->{'PREDICAO'} = 0; 
                    $item->{'COBERTURA'} = 0;
                    break;
            }
            return $item;
        });

        if ($request->get('negativos', false) == 'true') {
            $dados = $dados->where('PREDICAO', '<', 0)->values();
        }

        return resposta($dados);
    }
}