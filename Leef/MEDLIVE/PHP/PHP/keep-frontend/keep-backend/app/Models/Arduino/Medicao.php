<?php

namespace App\Models\Arduino;

use Illuminate\Database\Eloquent\Model;

class Medicao extends Model {
    protected $fillable = [ 'idsensor', 'temperatura', 'umidade', 'datahora', 'timestamp' ];
    protected $guarded = ['idmedicao'];
    protected $table = 'arduino_sensores_medicoes';
    protected $primaryKey = 'idmedicao';
    public $timestamps = false;
}
