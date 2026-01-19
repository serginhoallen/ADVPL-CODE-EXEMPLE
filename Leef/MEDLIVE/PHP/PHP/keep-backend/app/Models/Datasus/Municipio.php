<?php

namespace App\Models\Datasus;

use Illuminate\Database\Eloquent\Model;

class Municipio extends Model {
    protected $fillable = [ 'idmunicipio','nome','uf','cadastro','populacao' ];
    protected $table = 'datasus_municipios';
    protected $primaryKey = 'idmunicipio';
    public $timestamps = false;
}