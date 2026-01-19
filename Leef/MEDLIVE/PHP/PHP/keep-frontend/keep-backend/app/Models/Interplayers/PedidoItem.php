<?php

namespace App\Models\Interplayers;

use App\Models\KeepModel;
use App\Models\Protheus\SUB;
use App\Models\Protheus\SB1;

class PedidoItem extends KeepModel {
    protected $fillable = ['idpedido','ean','quantidade','quantidade_atend','preco','desconto','lote','motivo_retorno','erro_proc','cancelamento','devolucao','motivo_devolucao','motivo_cancelamento','recno_sb1','recno_sub','recno_sc7','quantidade_solicitada'];
    protected $guarded = ['id'];
    protected $table = 'interplayers_pedidos_itens';
    protected $primaryKey = 'id';

    public function pedido() {
        return $this->belongsTo(Pedido::class, 'idpedido');
    }

    public function item_sub() {
        return $this->belongsTo(SUB::class, 'recno_sub', 'R_E_C_N_O_');
    }

    public function produto_sb1() {
        return $this->belongsTo(SB1::class, 'recno_sb1', 'R_E_C_N_O_');
    }
}