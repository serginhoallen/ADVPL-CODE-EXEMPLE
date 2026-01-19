<?php

namespace App\Http\Controllers\Resources;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

use App\Models\Protheus\CN9;

class ProtheusContratosController extends ResourceController {
    protected $model = CN9::class;

    public function pedidosxnotas($id, Request $request) {
        $query = (new $this->model)->pedidosNotas();
        $query->where('CN9010.R_E_C_N_O_', $id);
        $dados = $query->get();
        return resposta($dados, false, 'Consulta Realizada!');
    }

    public function interacoes($id, Request $request) {
        $contrato = $this->model::find($id);
        $dados = $contrato->relatorioInteracoes();
        return resposta($dados, false, 'Consulta realizada');
    }
}


