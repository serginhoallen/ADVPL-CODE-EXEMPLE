<?php

namespace App\Models;

class InteracaoPendContrato extends KeepModel {
    protected $fillable = [ 'recno_produto','recno_pedido','recno_contrato','recno_cliente','interacao','idusuario' ];
    protected $guarded = ['idinteracao'];
    protected $table = 'interacoes_pendcontratos';
    protected $primaryKey = 'idinteracao';

    public function usuario() {
        return $this->belongsTo(Usuario::class, 'idusuario', 'idusuario');
    }


    //Eventos
    protected static function booted()
    {
        static::creating(function ($interacao) {
            $interacao->idusuario = auth()->user()->idusuario;
        });
        static::updating(function ($interacao) {
            $interacao->idusuario = auth()->user()->idusuario;
        });
    }
}


