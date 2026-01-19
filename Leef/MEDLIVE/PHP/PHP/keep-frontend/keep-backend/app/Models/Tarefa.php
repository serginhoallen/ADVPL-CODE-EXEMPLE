<?php

namespace App\Models;

use App\Models\Usuario;
use App\Models\TabelaGenerica;
use App\Models\SAC\ChamadoSac;

class Tarefa extends KeepModel {
    protected $fillable = ['idorigem','idusuario','descricao','data_ini','data_fim','tipo','idencaminhamento'];
    protected $guarded = ['idtarefa'];
    protected $table = 'tarefas';
    protected $primaryKey = 'idtarefa';

    public function interacoes() {
        return $this->hasMany(TarefaInteracao::class, 'idtarefa', 'idtarefa');
    }

    public function usuario() {
        return $this->belongsTo(Usuario::class, 'idusuario', 'idusuario');
    }

    public function tarefaTI() {
        return $this->hasOne(TarefaTI::class, 'idtarefa');
    }

    public function motivo() {
        return $this->belongsTo(TabelaGenerica::class, 'idencaminhamento', 'id')->where('tabela', 'T6');
    }
    
    public function chamadoSac() {
        return $this->belongsTo(ChamadoSac::class, 'idorigem', 'idsac');
    }
}




