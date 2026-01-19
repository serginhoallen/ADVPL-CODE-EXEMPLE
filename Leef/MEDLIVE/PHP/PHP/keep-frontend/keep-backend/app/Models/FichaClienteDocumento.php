<?php

namespace App\Models;

class FichaClienteDocumento extends KeepModel {
    protected $fillable = [ 'nome','path','idficha' ];
    protected $guarded = ['id'];
    protected $table = 'ficha_clientes_documentos';
    protected $primaryKey = 'id';

    public function ficha() {
        return $this->belongsTo(Ficha::class, 'idficha', 'idficha');
    }
}