<?php

namespace App\Models\Arduino;

use Illuminate\Database\Eloquent\Model;

class Sensor extends Model {
    protected $fillable = [ 'descricao' ];
    protected $guarded = ['idsensor'];
    protected $table = 'arduino_sensores';
    protected $primaryKey = 'idsensor';
    public $timestamps = false;
}