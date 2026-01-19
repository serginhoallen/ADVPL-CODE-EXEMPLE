<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;

use App\Models\UsuarioAgendamento;

class UsuarioAgendamentosController extends ResourceController {
    protected $model = UsuarioAgendamento::class;

    public function index(Request $request) {
        $query = $this->applyParameters($request);
        $query->where('idusuario', auth()->user()->idusuario);
        $resource = $this->fireQuery($request, $query);
        return resposta($resource->toArray());
    }

    public function store(Request $request) {
        $model = new $this->model;
        $model->fill($request->all());
        $model->idusuario = auth()->user()->idusuario;
        if ($model->save()) {
            return resposta($model, false, 'Criado com sucesso', 201);
        } else {
            return resposta($model, true, 'Erro na criação'); 
        }
    }
}
