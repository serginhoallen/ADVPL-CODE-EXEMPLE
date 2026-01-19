<?php

namespace App\Models;

use App\Models\Protheus\SA1;

class PedidoMonitor extends KeepModel {
    protected $fillable = [ 'filial','pedido','recno_sa1','cod_status','status','num_nf','serie_nf','chave_nf','valor','total_itens','total_volumes','recno_sa4','peso_bruto','peso_liquido','status_nota','mensagem_nota' ];
    protected $guarded = ['id'];
    protected $table = 'pedidos_monitor';
    protected $primaryKey = 'id';

    public function getValorAttribute($valor) {
        return floatval($valor);
    }
    
    public function cliente() {
        return $this->belongsTo(SA1::class, 'recno_sa1', 'R_E_C_N_O_');
    }
}