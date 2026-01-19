<?php

namespace App\Models;

class Visitante extends KeepModel {
    protected $fillable = [ 'nome','apelido','foto','tipo','tela','idempresa' ];
    protected $guarded = ['id'];
    protected $table = 'visitantes';
    protected $primaryKey = 'id';

    public function empresa() {
        return $this->belongsTo(Visitante::class, 'idempresa');
    }

    public function getFotoAttribute($value)  {
        if ($value) {
            return config('app.url') . "/storage/" . $value;
        }
        return '';
    }
}





