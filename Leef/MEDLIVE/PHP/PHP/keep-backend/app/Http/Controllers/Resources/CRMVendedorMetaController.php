<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;
use Illuminate\Validation\Rule;
use Carbon\Carbon;

use App\Models\CRM\VendedorMeta;
use App\Models\CRM\NucleoVendedor;

class CRMVendedorMetaController extends ResourceController {
    protected $model = VendedorMeta::class;

    public function index(Request $request) {
        $query = $this->applyParameters($request);

        $vendedores = [];
        if ($request->filled('vendedor')) {
            $vendedores = [$request->vendedor];
        } elseif ($request->filled('nucleo')) {
            $v = NucleoVendedor::where('idnucleo', $request->nucleo);
            $vendedores = $v->pluck('codigo_protheus');
        }
        if (count($vendedores) > 0) {
            $query->whereIn('codigo_protheus', $vendedores);
        }

        $resource = $this->fireQuery($request, $query);
        return resposta($resource->toArray());
    }

    public function store(Request $request) {
        $request->validate([
            'periodo' => [
                'required',
                'date',
                Rule::unique('crm_vendedores_metas')->where(function ($query) use($request) {
                    return $query
                        ->where('periodo', $request->get('periodo'))
                        ->where('codigo_protheus', $request->get('codigo_protheus'))
                        ->whereNull('deleted_at');
                })
            ],
            'meta' => 'required|numeric',
            'codigo_protheus' => 'required|exists:crm_nucleos_vendedores,codigo_protheus',
            'idnucleo' => 'nullable'
        ], [
            'periodo.unique' => 'Vendedor não deve possuir duas metas no mesmo período.'
        ]);
        return parent::store($request);
    }

    public function metasAtuais(Request $request) {
        $periodo = Carbon::now()->setDay(1);
        $query = $this->applyParameters($request);
        $query->whereDate('periodo', $periodo);
        if ($tipo = $request->get('tipo', null)) {
            $query->where('tipo', $tipo);
        }
        $resource = $this->fireQuery($request, $query);
        $resource->append('historico');
        return resposta($resource->toArray());
    }
}