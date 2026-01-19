<?php

namespace App\Http\Controllers\Resources;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

use App\Models\Protheus\SF1;

class ProtheusNotasEntradaController extends ResourceController {
    protected $model = SF1::class;

    public function index(Request $request) {
        $query = $this->applyParameters($request);

        if ($request->filled('docorigem')) {
            $query->whereHas('itens', function($q) use($request) {
                $q->where('D1_NFORI', $request->docorigem);
            });
        }

        $resource = $this->fireQuery($request, $query);
        return resposta($resource->toArray());
    }
}
