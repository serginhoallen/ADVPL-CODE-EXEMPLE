<?php

namespace App\Models\Fidelize;

use App\Models\KeepModel;

class PedidoAut extends KeepModel {
    protected $fillable = [ 'idfidelize','client_identification','wholesaler','client_code','commercial_condition','status','total_products','total_value','cotacao_erp','pedido_erp','nf_erp','filial_erp' ];
    protected $table = 'fidelize_pedidos_aut';
    protected $primaryKey = 'id';
    public $incrementing = false;

    public function itens() {
        return $this->hasMany(PedidoItemAut::class, 'grouped_order_id');
    }
}

