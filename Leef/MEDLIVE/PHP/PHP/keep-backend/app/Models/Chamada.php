<?php

namespace App\Models;

class Chamada extends KeepModel {
    protected $fillable = ['idusuario','dataini','duracao','arquivo','origem','destino','idnative','situacao','mensagem','direcao'];
    protected $guarded = ['idchamada'];
    protected $table = 'chamadas';
    protected $primaryKey = 'idchamada';
}