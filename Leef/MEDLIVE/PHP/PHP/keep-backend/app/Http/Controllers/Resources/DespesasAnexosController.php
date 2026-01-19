<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;
use Storage;

use App\Models\DespesasAnexos;

class DespesasAnexosController extends ResourceController {
    protected $model = DespesasAnexos::class;

    public function baixarDoc(Request $request, $id) {
        if ($doc = DespesasAnexos::find($id)) {
            return Storage::disk('despesas_doc')->download($doc->path);
        }
        return resposta(null, true, 'Anexo não encontrado!');
    }

    public function delete(Request $request) {
        if ($model = $this->model::where(["id"=>$request->get("id")])) {
            $model->delete();
            return resposta([], false, 'Registro apagado');
        }
        return resposta($model, true, 'Nenhum registro apagado');
    }
}
