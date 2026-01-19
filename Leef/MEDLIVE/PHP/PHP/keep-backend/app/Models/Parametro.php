<?php

namespace App\Models;

class Parametro extends KeepModel {
    protected $fillable = [ 'parametro','valor','descricao' ];
    protected $table = 'parametros';

    public static function getParametro($parametro) {
        if($par = Parametro::where('parametro', $parametro)->first()) {
            return $par->valor;
        }
        return null;
    }
}