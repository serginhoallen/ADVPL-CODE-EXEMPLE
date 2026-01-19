<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Log extends Model {
    protected $fillable = [ 'idusuario','rotina','url','obs' ];
    protected $guarded = ['idlog'];
    protected $table = 'logs';
    protected $primaryKey = 'idlog';

    public function usuario() {
        return $this->belongsTo(Usuario::class, 'idusuario', 'idusuario');
    }
}










