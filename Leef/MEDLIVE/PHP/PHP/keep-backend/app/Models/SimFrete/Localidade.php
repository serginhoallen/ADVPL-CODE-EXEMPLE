<?php

namespace App\Models\SimFrete;

use Illuminate\Database\Eloquent\Model;

class Localidade extends Model {
    protected $fillable = [ 'nome', 'uf'];
    protected $guarded = ['idlocalidade'];
    protected $table = 'simfrete_localidades';
    protected $primaryKey = 'idlocalidade';
    public $timestamps = false;
}
