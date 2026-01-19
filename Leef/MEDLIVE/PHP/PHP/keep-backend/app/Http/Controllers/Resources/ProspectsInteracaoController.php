<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;
use App\Models\ProspeccaoInteracao;

class ProspectsInteracaoController extends ResourceController {
    protected $model = ProspeccaoInteracao::class;

    //Vai fazer com a SUS
    public function store(Request $request) {
        $body = $request->all();
        $body['idusuario'] = auth()->user()->idusuario;
        $body['usuario'] = auth()->user()->nome;
        $body['datahora'] = date('Y-m-d H:i:s');

        if (!is_numeric($body['idestab_datasus'])) {
            unset($body['idestab_datasus']);
        }

        $model = $this->model::create($body);
        if ($etapa = $request->get('etapa_funil')) {
            if ($prospect = $model->prospectProtheus()) {
                $status = array_flip(config('protheus.status_prospects'));
                if ($etapa_protheus = @$status[$etapa]) {
                    $prospect->setAttribute('US_STATUS', $etapa_protheus)->save();
                }
            }
        }
        return resposta($model);
    }

    public function update(Request $request, $id) {
        if ($model = $this->model::find($id)) {
            $model->update($request->all());
            if ($etapa = $request->get('etapa_funil')) {
                if ($prospect = $model->prospectProtheus()) {
                    $status = array_flip(config('protheus.status_prospects'));
                    if ($etapa_protheus = $status[$etapa]) {
                        $prospect->setAttribute('US_STATUS', $etapa_protheus)->save();
                    }
                }
            }
            return resposta($model, false, 'Atualizado!');
        }
        return resposta($model, true, 'Não atualizado');
    }
}
