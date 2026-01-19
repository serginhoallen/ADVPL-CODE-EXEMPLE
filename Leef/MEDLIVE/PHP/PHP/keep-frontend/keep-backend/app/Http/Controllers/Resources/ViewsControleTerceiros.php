<?php

namespace App\Http\Controllers\Resources;
use DB;
use Illuminate\Http\Request;

class ViewsControleTerceiros extends ResourceController {
    protected $is_view = true;
    protected $colunas = ['OPERACAO', 'DATA', 'DOCUMENTO', 'CODIGO_CLIENTE', 'LOJA', 'NOME_CLIENTE', 'PRODUTO', 'FABRICANTE', 'NOTA', 'LOTE', 'ARMAZEM', 'TES', 'TIPO_OPERACAO'];

    public function get(Request $request){        
        $query = DB::connection('protheus')->table('CONTROLE_TERCEIRO');        
        $query = $this->applyParameters($request, $query);
        $response = $this->fireQuery($request, $query)->toArray();

        if ($request->page == 1) {
            $query->columns = [];
            $query->orders = [];
            $query->selectRaw("COUNT(CASE OPERACAO WHEN 'SAIDA' THEN 1 ELSE NULL END) AS countSaidas, COUNT(CASE OPERACAO WHEN 'ENTRADA' THEN 1 ELSE NULL END) AS countEntradas");
            $summaries = $query->get()[0];
            $response['countSaidas'] = floatval($summaries->countSaidas);
            $response['countEntradas'] = floatval($summaries->countEntradas);                        
        }
        return resposta($response);
    }
}
