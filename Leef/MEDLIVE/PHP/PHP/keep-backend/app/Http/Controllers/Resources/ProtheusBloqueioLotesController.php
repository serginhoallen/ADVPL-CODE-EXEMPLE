<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;

use App\Models\Protheus\SDD;

class ProtheusBloqueioLotesController  extends ResourceController {
    protected $model = SDD::class;

    public function bloquear(Request $request) {
        $request->validate([
            'filial' => 'required',
            'local' => 'required',
            'lote' => 'required',
            'motivo' => 'required|in:IN,ND,US,VC,VV',
            'produto' => 'required|exists:protheus.SB1010,B1_COD',
            'quantidade' => 'required|numeric'
        ]);
        $retorno = SDD::bloquearEstoque($request->all());
        return resposta($retorno['dados'], $retorno['erro'], $retorno['mensagem']);
    }

    public function liberar(Request $request) {
        $request->validate([
            'filial' => 'required',
            'doc' => 'required'
        ]);
        $retorno = SDD::liberarEstoque($request->all());
        return resposta($retorno['dados'], $retorno['erro'], $retorno['mensagem']);
    }
}
