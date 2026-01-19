<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;

use App\Models\Protheus\SD3;

class ProtheusMovEstoqueController extends ResourceController {
    protected $model = SD3::class;

    public function ajustarEstoque(Request $request) {
        $request->validate([
            'codigo' => 'required|exists:protheus.SB1010,B1_COD',
            'operacao' => 'required|in:E,S',
            'movimentos' => 'required|array',
            'movimentos.*.quantidade' => 'required|integer',
            'movimentos.*.armazem' => 'required',
            'movimentos.*.lote' => 'required'
        ]);
        $ajuste = SD3::ajustaEstoque($request->all());
        return resposta(null, $ajuste['erro'], $ajuste['mensagem']);
    }
}
