<?php

namespace App\Models;

class FichaClienteTracker extends KeepModel {
    protected $fillable = [ 'idficha','idusuario','acao' ];
    protected $guarded = ['idtracker'];
    protected $table = 'ficha_clientes_tracker';
    protected $primaryKey = 'idtracker';

    public function usuario() {
        return $this->belongsTo(Usuario::class, 'idusuario', 'idusuario');
    }
}