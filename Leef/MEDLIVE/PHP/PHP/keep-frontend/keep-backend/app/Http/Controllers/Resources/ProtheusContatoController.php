<?php

namespace App\Http\Controllers\Resources;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

use App\Models\Protheus\SU5;

class ProtheusContatoController extends ResourceController {
    protected $model = SU5::class;

    public function update(Request $request, $id) {
        if ($model = $this->model::find($id)) {
            $dados = collect($request->all())->filter(function($item, $key){
                return $item != null;
            })->all();
            if (@$dados['U5_NIVER']) {
                $dados['U5_NIVER'] = str_replace('-', '', $dados['U5_NIVER']);
            }
            $model->update($dados);
            return resposta($model, false, 'Atualizado!');
        }
        return resposta($model, true, 'Não atualizado');
    }

    public function store(Request $request) {
        $model = new $this->model;
        $model->fill($request->all());

        $ultCodProtheus = SU5::proxCod();    

        $model->U5_MSBLQL = '2';
        $model->U5_CODUSR = '000000';
        $model->U5_SOLICTE = '2';
        $model->U5_ATIVO = '1';
        $model->U5_CODCONT = $ultCodProtheus;

        if ($model->save()) {
            return resposta($model, false, 'Criado com sucesso', 201);
        } else {
            return resposta($model, true, 'Erro na criação'); 
        }
    }

}
