<?php

namespace App\Models\IA\Recorrencia;

use App\Models\KeepModel;

class Interacao extends KeepModel {
    protected $fillable = ['texto','idcliente', 'idproduto'];
    protected $guarded = ['idinteracao'];
    protected $table = 'ia_recorrencias_interacoes';
    protected $primaryKey = 'idinteracao';
}
