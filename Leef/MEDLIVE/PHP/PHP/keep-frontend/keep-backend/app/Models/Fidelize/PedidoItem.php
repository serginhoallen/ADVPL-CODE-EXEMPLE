<?php

namespace App\Models\Fidelize;

use Illuminate\Database\Eloquent\Model;

use App\Models\Protheus\SB1;

class PedidoItem extends Model {
    protected $fillable = [ 'idpedido','ean','amount','discount_percentage','net_value','monitored','invoice_ean','response_amount','unit_discount_percentage','unit_discount_value','unit_net_value','industry_consideration','wholesaler_consideration','percentage_discount_return','icms_percentage_transfer','source_product' ];
    protected $guarded = ['id'];
    protected $table = 'fidelize_pedidos_itens';
    protected $primaryKey = 'id';

    public function produto() {
        return $this->belongsTo(SB1::class, 'ean', 'B1_CODGTIN')->where('B1_FILIAL', '0101');
    }
}