<?php

namespace App\Http\Controllers\Pages;

use Illuminate\Http\Request;

class NovoPosicaoController extends PageController {
    /**
     * Função que atualiza os dados do usuário logado
     */
    public function lista(Request $request) {
        $request->validate([
            'emissao_de' => 'required|date',
            'emissao_ate' => 'required|date',
            'pedido' => 'string',
            'segmento' => 'in:1,2',
            'operacoes' => 'in:O,F|nullable'
        ]);
    }
}
