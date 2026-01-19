<?php

namespace App\Models;

class UsuarioLembrete extends KeepModel {
    protected $fillable = [ 'idusuario','agendado_para','lembrete','executado' ];
    protected $guarded = ['idlembrete'];
    protected $table = 'usuarios_lembretes';
    protected $primaryKey = 'idlembrete';

    public function usuario() {
        return $this->belongsTo(Usuario::class, 'idusuario', 'idusuario');
    }
}





