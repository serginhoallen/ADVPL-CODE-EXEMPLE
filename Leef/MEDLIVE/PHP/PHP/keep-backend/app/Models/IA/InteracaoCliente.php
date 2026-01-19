<?php

namespace App\Models\IA;

use App\Models\KeepModel;

class InteracaoCliente extends KeepModel {
    protected $fillable = [ 'descricao','acao','status', 'idcliente' ];
    protected $guarded = ['idinteracao'];
    protected $table = 'ia_clientes_interacoes';
    protected $primaryKey = 'idinteracao';    
}


