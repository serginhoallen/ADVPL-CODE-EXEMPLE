<?php

namespace App\Http\Controllers\Pages;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

use App\Jobs\IntegracaoInterPlayersJob;
use App\Models\Interplayers\Pedido;
use App\Models\Interplayers\PedidoItem;

class InterplayersController extends Controller {
    public function ordens(Request $request) {
        $ordens = Pedido::with('cliente','itens')->get();
        return resposta($ordens);
    }

    public function showOrder(Request $request, $id) {
        if ($pedido = Pedido::find($id)) {
            $ped = $pedido->load(['cliente','itens.produto_sb1:B1_FILIAL,B1_COD,B1_DESC,B1_CODGTIN,B1_CONV,B1_TIPCONV,R_E_C_N_O_']);
            return resposta($ped);
        } else {
            return resposta(null, true, 'Pedido não encontrado', 402);
        }
    }

    public function importar() {
        (new IntegracaoInterPlayersJob('ret_pedidos'))->handle();
        return resposta(null, false, 'Importação Interplayers finalizada!');
    }

    public function gerarCotacao(Request $request) {
        $request->validate([
            'id' => 'required|exists:fidelize_pedidos,id',
            'itens' => 'required|array',
            'itens.*.id' => 'required|exists:fidelize_pedidos_itens,id'
        ]);

        $pedido = Pedido::find($request->id);
        $itens = [];
        foreach ($request->itens as $value) {
            array_push($itens, PedidoItem::find($value['id']));
        }
        $response = Pedido::converterCotacao($pedido, $itens);
        return resposta($response);
    }

    public function naoAtender(Request $request) {
        $request->validate([
            'idpedido' => 'required|exists:fidelize_pedidos,id',
            'reason' => 'required'
        ]);

        $pedido = Pedido::find($request->idpedido);
        $ret = (new IntegracaoFidelizeJob('enviaNaoAtendimento', ['pedido' => $pedido, 'reason' => $request->reason]))->handle();
        return resposta($ret);
    }

    public function cancelarPedido(Request $request) {
        $request->validate([
            'idpedido' => 'required|exists:interplayers_pedidos,id',
            'itens' => 'required|array',
            'itens.*.ean' => 'required',
            'itens.*.motivo_cancelamento' => 'required|in:1,2,3,4,5,6,7,8,9,10,11,12,13,97'
        ]);
        $pedido = Pedido::find($request->idpedido);
        $ret = Pedido::cancelarPedido($pedido, $request->itens);
        return resposta($ret);
    }
}
