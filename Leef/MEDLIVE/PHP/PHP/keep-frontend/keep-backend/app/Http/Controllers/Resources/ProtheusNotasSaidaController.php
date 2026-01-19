<?php

namespace App\Http\Controllers\Resources;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Carbon\Carbon;

use App\Models\Protheus\SF2;
use App\Models\CRM\NucleoVendedor;

class ProtheusNotasSaidaController extends ResourceController {
    protected $model = SF2::class;

    public function semCarga(Request $request) {
        $vendedores = [];
        if ($request->filled('vendedor')) {
            $vendedores = [$request->vendedor];
        } elseif ($request->filled('nucleo')) {
            $v = NucleoVendedor::where('idnucleo', $request->nucleo);
            $vendedores = $v->pluck('codigo_protheus');
        } else {
            $vendedores = auth()->user()->vendedor ? [auth()->user()->vendedor] : [];
        }
        $semcarga = SF2::where('F2_MDTCARG', '')->where(function($q) use($vendedores) {
            $q->whereIn('F2_VEND1', $vendedores);
            $q->orWhereIn('F2_VEND2', $vendedores);
        })->whereDate('F2_EMISSAO', Carbon::now()->subMonth())
            ->with(['itens:D2_FILIAL,D2_DOC,D2_SERIE,D2_CLIENTE,D2_LOJA','cliente:A1_FILIAL,A1_COD,A1_LOJA,A1_NOME'])
            ->get();

        return resposta($semcarga, false, 'Consulta realizada!');
    }
}
