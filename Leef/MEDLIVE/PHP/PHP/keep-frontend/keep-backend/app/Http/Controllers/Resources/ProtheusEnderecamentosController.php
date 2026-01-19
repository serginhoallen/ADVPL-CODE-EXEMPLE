<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;

use App\Models\Protheus\SDA;

class ProtheusEnderecamentosController  extends ResourceController {
    protected $model = SDA::class;

    public function index(Request $request) {
        $query = $this->applyParameters($request);

        if ($tipo = $request->get('tipo', null)) {
            if (in_array($tipo, ['D','N'])) {
                $query->where('DA_TIPONF', $tipo);
            }
        }

        $resource = $this->fireQuery($request, $query);
        return resposta($resource->toArray());
    }

    public function enderecar(Request $request) {
        $request->validate([
            'filial' => 'required',
            'armazem' => 'required',
            'numseq' => 'required',
            'produto' => 'required|exists:protheus.SB1010,B1_COD'
        ]);
        $retorno = SDA::enderecar($request->all());
        return resposta($retorno['dados'], $retorno['erro'], $retorno['mensagem']);
    }
}