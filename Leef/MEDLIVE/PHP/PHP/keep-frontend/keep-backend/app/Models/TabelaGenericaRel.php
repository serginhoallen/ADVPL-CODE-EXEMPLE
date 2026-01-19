<?php

namespace App\Models;

class TabelaGenericaRel extends KeepModel {
    protected $fillable = [ 'idorigem','iddestino' ];
    protected $table = 'tabelas_genericas_rel';
}