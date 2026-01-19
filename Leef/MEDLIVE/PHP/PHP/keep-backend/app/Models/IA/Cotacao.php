<?php

namespace App\Models\IA;

use App\Models\KeepModel;

class Cotacao extends KeepModel {
    protected $fillable = [ 'idinteracao','idproduto','idcliente','idfornecedor','preco', 'quantidade','observacao','cotacao_ganha','preco_ganho','marca_concorrencia', 'duracao', 'cotacao', 'preco_total' ];
    protected $guarded = ['idcotacao'];
    protected $table = 'ia_cotacao';
    protected $primaryKey = 'idcotacao';    
}


