<?php

namespace App\Models;
use App\Models\Usuario;

class TarefaArquivo extends KeepModel {
    protected $fillable = ['name','url','idtarefa','idinteracao'];
    protected $guarded = ['id'];
    protected $table = 'tarefas_arquivos';
    protected $primaryKey = 'id';

    public function tarefa() {
        return $this->belongsTo(Tarefa::class, 'idtarefa');
    }

    public function interacao() {
        return $this->belongsTo(TarefaInteracao::class, 'idinteracao', 'idinteracao');
    }
}