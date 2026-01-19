<?php

namespace App\Models\Loja_Integrada;

use Illuminate\Database\Eloquent\Model;

class Produto extends Model {
    protected $fillable = ['id_loja','nome','gtin','sku','ativo','bloqueado','removido','largura','altura','profundidade','peso','preco_cheio','preco_promo','quantidade','quantidade_disponivel','quantidade_reservada'];
    protected $guarded = ['id'];
    protected $table = 'lojaintegrada_produtos';
    protected $primaryKey = 'id';
    protected $casts = [
        'bloqueado' => 'boolean',
        'ativo' => 'boolean',
        'removido' => 'boolean'
    ];

}
