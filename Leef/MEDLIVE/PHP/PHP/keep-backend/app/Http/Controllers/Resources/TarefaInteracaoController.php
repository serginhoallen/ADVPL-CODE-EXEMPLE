<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;

use App\Models\TarefaInteracao;

class TarefaInteracaoController extends ResourceController {
    protected $model = TarefaInteracao::class;

    public function store(Request $request) {
        $request->validate([
            'idtarefa' => 'required',
            'descricao' => 'required'
        ]);
        $model = new $this->model;
        $model->fill($request->all());
        $model->idusuario = auth()->user()->idusuario;
        if ($model->save()) {
            return resposta($model->load('usuario'), false, 'Criado com sucesso', 201);
        } else {
            return resposta($model, true, 'Erro na criação'); 
        }
    }
}
