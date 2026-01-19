<?php

namespace App\Http\Controllers\Resources;

use App\Models\FichaClienteInteracao;
use Illuminate\Http\Request;

class CRMFichaClientesInteracaoController extends ResourceController {
    protected $model = FichaClienteInteracao::class;

    /**
     * Store a newly created resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return \Illuminate\Http\Response
     */
    public function store(Request $request) {
        $request->validate([
            'interacao' => 'required',
            'liberacao' => 'required|in:cad,fin,tec,fis,com',
            'aprovado' => 'required|in:S,N',
            'idficha' => 'required|exists:ficha_clientes,idficha'
        ]);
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
