<?php

namespace App\Http\Controllers\Pages;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

use App\Jobs\IntegracaoFidelizeJob;
use App\Models\Fidelize\Pedido;
use App\Models\Fidelize\PedidoItem;

class FidelizeController extends Controller {
    public function ordens(Request $request) {
        $ordens = Pedido::with('cliente','pedido','cotacao')->get()->append('status');
        return resposta($ordens);
    }

    public function showOrder(Request $request, $id) {
        if ($pedido = Pedido::find($id)) {
            $ped = $pedido->load(['cliente','itens.produto:B1_FILIAL,B1_COD,B1_DESC,B1_CODGTIN,B1_CONV,B1_TIPCONV']);
            $ped->itens->transform(function($item) {
                $item->{'saldo'} = $item->produto->B1_TIPCONV == 'D' ? $item->produto->saldo / $item->produto->B1_CONV :  $item->produto->saldo * $item->produto->B1_CONV;
                return $item;
            });

            return resposta($ped);
        } else {
            return resposta(null, true, 'Pedido não encontrado', 402);
        }
    }

    public function importar() {
        (new IntegracaoFidelizeJob('getOrders'))->handle();
        return resposta(null, false, 'Importação Fidelize finalizada!');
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
            'idpedido' => 'required|exists:fidelize_pedidos,id'
        ]);

        $pedido = Pedido::find($request->idpedido);
        $ret = (new IntegracaoFidelizeJob('cancelaPedido', ['pedido' => $pedido]))->handle();
        return resposta($ret);
    }
}
