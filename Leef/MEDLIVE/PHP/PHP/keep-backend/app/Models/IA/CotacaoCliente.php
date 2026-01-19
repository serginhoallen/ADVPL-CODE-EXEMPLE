<?php

namespace App\Models\IA;

use App\Models\KeepModel;

class CotacaoCliente extends KeepModel {
    protected $fillable = [ 'idinteracao','idproduto','idcliente','idcampanha','preco', 'quantidade','observacao','cotacao_ganha','preco_ganho','marca_concorrencia', 'situacao'];
    protected $guarded = ['idcotacao'];
    protected $table = 'ia_cotacoes_clientes';
    protected $primaryKey = 'idcotacao';  
    
    public function produto() {
        return $this->hasOne(Produto::class, 'idproduto', 'idproduto');
    }

    public function cliente() {
        return $this->hasOne(Cliente::class, 'idcliente', 'idcliente');
    }
}


