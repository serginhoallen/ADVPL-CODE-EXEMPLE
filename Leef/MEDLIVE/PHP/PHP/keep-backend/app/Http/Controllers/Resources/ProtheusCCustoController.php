<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;
use App\Models\Protheus\CTT;

class ProtheusCCustoController extends ResourceController {
    protected $model = CTT::class;

    public function descricao(Request $request) {
        $descricao = CTT::where('CTT_CUSTO', $request->ccusto)
        ->get();

        return resposta($descricao, false, 'Consulta realizada!');
    }

}
