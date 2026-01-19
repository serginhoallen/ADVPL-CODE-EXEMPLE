<?php

namespace App\Http\Controllers\Resources;

use Storage;
use Illuminate\Http\Request;

use App\Models\Visitante;

class VisitanteController extends ResourceController {
    protected $model = Visitante::class;

    public function store(Request $request) {
        $request->validate([
            'nome' => 'required',
            'arquivo' => 'required|file'
        ]);

        $foto = $request->file('arquivo')->store('visitantes', 'public');

        $model = new $this->model;
        $model->fill($request->all());
        $model->foto = $foto;
        if ($model->save()) {
            return resposta($model, false, 'Criado com sucesso', 201);
        } else {
            return resposta($model, true, 'Erro na criação'); 
        }
    }

    public function update(Request $request, $id) {
        $request->validate([
            'arquivo' => 'file'
        ]);
        if ($model = $this->model::find($id)) {
            $model->fill($request->all());

            if ($request->has('arquivo')) {
                $foto = $request->file('arquivo')->store('visitantes', 'public');
                $model->foto = $foto;
            }

            $model->save();
            return resposta($model, false, 'Atualizado!');
        }
        return resposta($model, true, 'Não atualizado');
    }

    public function aplicarTela(Request $request) {
        $request->validate([
            'visitantes' => 'required|array',
            'visitantes.*.id' => 'exists:visitantes,id'
        ]);

        Visitante::where('tela', true)->each(function($q) {
            $q->update(['tela' => false]);
        });

        foreach ($request->visitantes as $v) {
           Visitante::find($v['id'])->update(['tela' => true]);
        }

        
        return resposta(null);
    }
}
