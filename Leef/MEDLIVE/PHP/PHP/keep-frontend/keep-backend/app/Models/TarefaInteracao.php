<?php

namespace App\Models;

class TarefaInteracao extends KeepModel {
    protected $fillable = ['idtarefa','descricao','idusuario','esforco','created_at'];
    protected $guarded = ['idinteracao'];
    protected $table = 'tarefas_interacoes';
    protected $primaryKey = 'idinteracao';

    public function usuario() {
        return $this->belongsTo(Usuario::class, 'idusuario', 'idusuario');
    }
}




