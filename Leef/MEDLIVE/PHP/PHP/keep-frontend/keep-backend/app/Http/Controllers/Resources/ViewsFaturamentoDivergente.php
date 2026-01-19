<?php

namespace App\Http\Controllers\Resources;
use DB;
use Illuminate\Http\Request;

class ViewsFaturamentoDivergente extends ResourceController {
    protected $is_view = true;
    protected $colunas = ['PEDIDO','CODCLIENTE','LOJA','CLIENTE','SEGMENTO','PRODUTO','EMISSAO','QTD_PEDIDO','VLRUNIT','QTD_FATURADA','QTD_CANCELADA','QTD_COLETADA', 'SALDO', 'VLRSALDO', 'VENDEDOR', 'NOTAFISCAL'];

    public function get(Request $request){        
        $query = DB::connection('protheus')->table('vw_faturamento_divergente');
        if($request->get("somenteColFat") == true){
            $query->whereRaw('QTD_COLETADA > CAST(QTD_FATURADA AS int)');
        }
        if($request->get("somenteFatCol") == true){
            $query->orWhereRaw('CAST(QTD_FATURADA AS int) > QTD_COLETADA');
        }        
        $query = $this->applyParameters($request, $query);
        $response = $this->fireQuery($request, $query)->toArray(); 
        
        if ($request->page == 1) {
            $query->columns = [];
            $query->orders = [];
            $query->selectRaw("SUM(SALDO) as TOTALSALDO, SUM(VLRSALDO) as TOTALVLRSALDO, COUNT(PEDIDO) as REGISTROS");
            $summaries = $query->get()[0];
            $response['TOTALSALDO'] = floatval($summaries->TOTALSALDO);
            $response['TOTALVLRSALDO'] = floatval($summaries->TOTALVLRSALDO);                        
            $response['REGISTROS'] = floatval($summaries->REGISTROS);                        
        }
        return resposta($response);
    }
}
