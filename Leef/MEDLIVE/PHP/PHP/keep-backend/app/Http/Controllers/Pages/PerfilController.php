<?php

namespace App\Http\Controllers\Pages;

use Illuminate\Http\Request;

class PerfilController extends PageController {
    /**
     * Função que atualiza os dados do usuário logado
     */
    public function atualizar(Request $request) {
        $usuario = auth()->user();
        $usuario->fill($request->all());
        if ($usuario->save()) {
            return response()->json($usuario);
        } else {
            return response()->json(['erro' => true]);
        }
    }
}
