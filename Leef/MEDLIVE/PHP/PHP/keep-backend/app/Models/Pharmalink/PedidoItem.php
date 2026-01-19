<?php

namespace App\Models\Pharmalink;

use Illuminate\Database\Eloquent\Model;

class PedidoItem extends Model {
    protected $fillable = [ 'idpedido','ean','codProdPLK','codProdDist','quantidadePedida','tipoEmbalagem','tipoDesconto','desconto',
                            'valorBrutoUnit','valorDescUnit','valorLiquidoUnit','cancelado','motivo','qtdAtendida' ];
    protected $guarded = ['id'];
    protected $table = 'pharmalink_pedido_itens';
    protected $primaryKey = 'id';
    public $timestamps = false;
}



