<?php

namespace App\Http\Controllers\Resources;
use Illuminate\Http\Request;

use App\Models\OrcamentoResponsavel;

class OrcamentoResponsavelController extends ResourceController {
    protected $model = OrcamentoResponsavel::class;

    public function delete(Request $request) {
        if ($model = $this->model::where(["idusuario"=>$request->get("idusuario"), "idccontabil" => $request->get("idccontabil")])) {
            $model->delete();
            return resposta([], false, 'Registro apagado');
        }
        return resposta($model, true, 'Nenhum registro apagado');
    }
}
