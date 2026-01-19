<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;

use App\Models\IA\Recorrencia\Interacao;
use App\Models\IA\Recorrencia\Status;

class IAInteracoesController extends ResourceController {
    protected $model = Interacao::class;

    public function store(Request $request) {
        $model = $this->model::create($request->all());
        if ($status = $request->get('status', false)) {
            $model->status = Status::updateOrCreate([
                'idcliente' => $model->idcliente,
                'idproduto' => $model->idproduto
            ], [
                'status' => $status
            ]);
        }
        return resposta($model);
    }
}
