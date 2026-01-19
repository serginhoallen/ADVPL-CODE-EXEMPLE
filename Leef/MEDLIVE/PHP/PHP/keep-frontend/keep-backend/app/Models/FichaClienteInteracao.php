<?php

namespace App\Models;

class FichaClienteInteracao extends KeepModel {
    protected $fillable = [ 'interacao','liberacao','aprovado','idusuario','idficha' ];
    protected $guarded = ['id'];
    protected $table = 'ficha_clientes_interacoes';
    protected $primaryKey = 'id';

    public function usuario() {
        return $this->belongsTo(Usuario::class, 'idusuario', 'idusuario');
    }
}


