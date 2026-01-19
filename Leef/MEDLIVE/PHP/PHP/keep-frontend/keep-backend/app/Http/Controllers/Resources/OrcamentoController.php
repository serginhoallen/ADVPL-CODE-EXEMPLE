<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;

use App\Models\Orcamento;
use App\Models\OrcamentoResposavel;

class OrcamentoController extends ResourceController {
    protected $model = Orcamento::class;

    public function index(Request $request) {
        $query = $this->applyParameters($request);
        $query->somenteAutorizados($request->get('responsaveis', null));        
        $query->contaContabil();  
        $query->where('ano', $request->get('ano', date('Y')));      
        $resource = $this->fireQuery($request, $query);
        return resposta($resource->toArray());
    }
}
