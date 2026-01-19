<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Integracao extends Model {
    protected $fillable = ['origem','destino','alvo','ultima','dados'];
    protected $guarded = ['id'];
    protected $table = 'integracoes';
    protected $primaryKey = 'id';
    public $timestamps = false;
}


