<?php

namespace App\Models\IA\Recorrencia;

use Illuminate\Database\Eloquent\Model;

class Vendedor extends Model {
    protected $fillable = [ 'codigo','nome' ];
    protected $guarded = ['idvendedor'];
    protected $table = 'ia_recorrencias_vendedores';
    protected $primaryKey = 'idvendedor';
    public $timestamps = false;
}


