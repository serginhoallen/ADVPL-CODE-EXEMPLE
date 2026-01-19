<?php

namespace App\Http\Controllers\Resources;
use DB;
use Illuminate\Http\Request;

use App\Models\CRM\NucleoVendedor;

class ViewCarteiraClientesController extends ResourceController {
    protected $is_view = true;
    protected $colunas = ['CODIGO','LOJA','NOME','NOMEFANTASIA','CONTATO','CODVENDEDOR','VENDEDOR','CODSEGMENTO','SEGMENTO','ESTADO','CIDADE','TELEFONE','R_E_C_N_O_','FAT_TOTAL','MESES','MEDIA_FATURAMENTO','SITUACAO','DIAS_SEM_COMPRA','PERC_FATURAMENTO','CODVENDEDOREXT','VENDEDOR2'];

    public function index(Request $request){
        $query = DB::table('vw_carteira_clientes');
        $query = $this->applyParameters($request, $query);

        if ($request->filled('nucleo')) {
            $v = NucleoVendedor::where('idnucleo', $request->nucleo);
            $vendedores = $v->pluck('codigo_protheus')->toArray();
            $query->whereIn('CODVENDEDOR', $vendedores);
        }

        return resposta($this->fireQuery($request, $query));
    }
}

