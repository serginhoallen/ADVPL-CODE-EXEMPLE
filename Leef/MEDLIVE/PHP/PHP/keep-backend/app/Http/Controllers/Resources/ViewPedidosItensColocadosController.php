<?php

namespace App\Http\Controllers\Resources;
use DB;
use Illuminate\Http\Request;

class ViewPedidosItensColocadosController extends ResourceController {
    protected $is_view = true;
    protected $colunas = ['Pedido','Emissao','Cliente','LojaCliente','Nomecliente','Segmento','DescricaoSegmento','Tipo','Item','Quantidade','Codproduto','Produto','UnidadeMedida','ValorUnitario','ValorTotal','Empenho'];

    public function index(Request $request){
        $query = DB::table('vw_pedidos_itens_colocados');
        $query = $this->applyParameters($request, $query);
        return resposta($this->fireQuery($request, $query));
    }
}


