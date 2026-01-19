<?php

namespace App\Models;

class AgendaRecebimentoTracker extends KeepModel {
    protected $fillable = ['idagendamento','idusuario','acao'];
    protected $table = 'agenda_recebimentos_tracker';

    public function usuario() {
        return $this->belongsTo(Usuario::class, 'idusuario', 'idusuario');
    }
}




