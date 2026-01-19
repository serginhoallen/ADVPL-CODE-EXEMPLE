<?php

namespace App\Http\Controllers\Resources;
use DB;
use Illuminate\Http\Request;
use Maatwebsite\Excel\Facades\Excel;

use App\Exports\BionexoExport;

class ViewProdutosBionexoController extends ResourceController {
    protected $is_view = true;
    protected $colunas = ['STATUS','CODIGO','GTIN','PRODUTO','FABRICANTE','MARCA','UNID_COMPRA','UNID_MEDIDA','EMBALAGEM','QTD_EMBALAGEM','SIMPRO','BRASINDICE','REFERENCIA','TUSS','ATC','REG_ANVISA','FORMA_FARMACEUTICA','PRINC_ATIVO','CONCENTRACAO','CODCLASSE','DESCCLASSE'];
    
    public function index(Request $request){
        $query = DB::table('vw_produtos_bionexo');
        $query = $this->applyParameters($request, $query);

        if ($filtro = $request->get('tipo', null)) {
            switch ($filtro) {
                case 'mat_odonto': $query->where('CODCLASSE', 'MO'); break;
                case 'medicamentos': $query->whereIn('CODCLASSE', ['ME','GN','ON','SA']); break;
                case 'mat_med': $query->where('CODCLASSE', 'MH'); break;
                case 'dietas_enterais': $query->where('CODCLASSE', 'NU'); break;
                case 'mat_limp_descart': $query->whereIn('CODCLASSE', ['HL','SN']); break;
            }
        }

        if ($status = $request->get('status', null)) {
            if ($status == 'ativos') {
                $query->where('B1_MSBLQL', '2');
            } else if ($status == 'inativos') {
                $query->where('B1_MSBLQL', '1');
            }
        }
        return resposta($this->fireQuery($request, $query));
    }

    public function gerarExcel(Request $request) {
        $request->validate([
            'tipo' => 'required'
        ]);
        return Excel::download(new BionexoExport($request->tipo, $request->status), "{$request->tipo}.xlsx", \Maatwebsite\Excel\Excel::XLSX);
    }
}
