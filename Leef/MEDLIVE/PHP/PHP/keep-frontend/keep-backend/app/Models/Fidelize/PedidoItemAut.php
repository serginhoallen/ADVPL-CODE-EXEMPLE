<?php

namespace App\Models\Fidelize;

use App\Models\KeepModel;

class PedidoItemAut extends KeepModel {
    protected $fillable = [ 'grouped_order_id','ean','ordered_quantity','wholesaler_discount','order_discount','unit_net_price','total_value','industry_order_code','product_reason','product_reason_detail','recno_sub','response_quantity' ];
    protected $table = 'fidelize_pedidos_itens_aut';
    protected $primaryKey = 'id';
    public $incrementing = false;
}