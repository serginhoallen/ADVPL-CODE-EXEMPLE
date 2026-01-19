<?php

namespace App\Http\Controllers\Resources;
use Illuminate\Http\Request;

use App\Models\Protheus\SB8;

class ProtheusLotesController extends ResourceController {
    protected $model = SB8::class;
    public function index(Request $request) {       
        $query = $this->applyParameters($request);
        if($request->get('bloqueados')){           
            $query->whereHas('bloqueios', function ($q){
                $q->where('DD_SALDO', "<>", "0");
            });           
        }
        $resource = $this->fireQuery($request, $query);
        return resposta($resource->toArray());
    }
}
