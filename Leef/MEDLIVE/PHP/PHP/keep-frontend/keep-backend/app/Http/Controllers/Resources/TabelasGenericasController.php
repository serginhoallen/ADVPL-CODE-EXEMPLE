<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;

use App\Models\TabelaGenerica;
use App\Models\TabelaGenericaRel;

class TabelasGenericasController extends ResourceController {
    protected $model = TabelaGenerica::class;

    public function store(Request $request) {
        $request->validate([
           'tabela' => 'required',
           'descricao' => 'requiredIf:cabecalho,true',
           'valor' => 'requiredIf:cabecalho,false',
           'cabecalho' => 'required|bool'
        ]);
        return parent::store($request);
    }

    public function createChild(Request $request) {
        $request->validate([
            'idorigem' => 'required|exists:tabelas_genericas,id',
            'iddestino' => 'required|exists:tabelas_genericas,id'
        ]);

        $model = new TabelaGenericaRel;
        $model->fill($request->all());
        if ($model->save()) {
            return resposta($model, false, 'Criado com sucesso', 201);
        } else {
            return resposta($model, true, 'Erro na criação'); 
        }
        
    }

    public function deleteChild(Request $request) {
        $request->validate([
            'idorigem' => 'required|exists:tabelas_genericas,id',
            'iddestino' => 'required|exists:tabelas_genericas,id'
        ]);
        if ($model = TabelaGenericaRel::where(['idorigem' => $request->idorigem, 'iddestino' => $request->iddestino])->first()) {
            $model->delete();
            return resposta([], false, 'Registro apagado');
        }
        return resposta($model, true, 'Nenhum registro apagado');
    }

}
