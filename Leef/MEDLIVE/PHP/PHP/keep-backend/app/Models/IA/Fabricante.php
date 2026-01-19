<?php

namespace App\Models\IA;

use Illuminate\Database\Eloquent\Model;

class Fabricante extends Model {
    protected $fillable = [ 'codigo','nome','loja' ];
    protected $guarded = ['idfabricante'];
    protected $table = 'ia_fabricantes';
    protected $primaryKey = 'idfabricante';
    public $timestamps = false;
}


