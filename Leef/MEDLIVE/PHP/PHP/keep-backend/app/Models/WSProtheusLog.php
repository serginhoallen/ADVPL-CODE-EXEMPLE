<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class WSProtheusLog extends Model {
    protected $fillable = [ 'operacao','parametros','dataini','datafim','chave','dados','erro','mensagem' ];
    protected $guarded = ['idlog'];
    protected $table = 'ws_protheus_logs';
    protected $primaryKey = 'idlog';
    public $timestamps = false;
}


