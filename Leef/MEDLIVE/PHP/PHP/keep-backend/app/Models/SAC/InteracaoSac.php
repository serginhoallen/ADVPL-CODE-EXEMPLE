<?php

namespace App\Models\SAC;

use App\Models\KeepModel;
use App\Models\Usuario;
use App\Models\Tarefa;
use App\Models\SAC\ArquivoSac;

class InteracaoSac extends KeepModel {
    protected $fillable = [ 'idusuario' , 'idsac', 'descricao', 'arquivos', 'editado', 'tipo'];
    protected $guarded = ['idinteracao'];
    protected $table = 'sac_interacoes';
    protected $primaryKey = 'idinteracao';    

    public function usuario() {
        return $this->belongsTo(Usuario::class, 'idusuario', 'idusuario');
    }

    public function tarefas() {
        return $this->hasOne(Tarefa::class, 'idorigem', 'idinteracao');
    }

    public function arquivos() {
        return $this->hasMany(ArquivoSac::class, 'idinteracao', 'idinteracao');
    }
}

