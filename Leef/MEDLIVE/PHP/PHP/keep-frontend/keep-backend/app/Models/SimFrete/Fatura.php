<?php

namespace App\Models\SimFrete;

use Illuminate\Database\Eloquent\Model;

class Fatura extends Model {
    protected $fillable = [ 'faturaNumero','emissao','vencimento','vencimentoOriginal','transportadoraCnpj','transportadoraNome','valorCobrado','valorAprovado','valorAprovadoFatura','valorCalculado','faturaSituacao','tipoPagamento','aprovacaoUsuario','aprovacaoDataHora','idtransportadora' ];
    protected $guarded = ['id'];
    protected $table = 'simfrete_faturas';
    protected $primaryKey = 'id';
    public $timestamps = false;
}


