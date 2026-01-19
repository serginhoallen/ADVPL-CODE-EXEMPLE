<?php

namespace App\Models;

class OrcamentoResponsavel extends KeepModel {
    protected $fillable = [ 'idccontabil','idusuario'];
    protected $guarded = ['idresponsavel'];
    protected $table = 'gestao_orcamentaria_responsaveis';
    protected $primaryKey = 'idresponsavel';

    public function usuario() {
        return $this->belongsTo(Usuario::class, 'idusuario', 'idusuario');
    }
 
}


