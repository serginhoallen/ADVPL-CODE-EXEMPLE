<?php

namespace App\Http\Controllers\Resources;
use DB;
use Illuminate\Http\Request;

class ViewRecebimentoController extends ResourceController {
    protected $is_view = true;
    protected $colunas = ['item_nr','lote','validade','armazem','saldo','aenderecar','data_recebimento','endereco','chavenf','descricao'];
    public function index(Request $request){
        $query = DB::connection('spark')->table('vw_recebimento');
        $query = $this->applyParameters($request, $query);
        return resposta($this->fireQuery($request, $query));
    }
}


    