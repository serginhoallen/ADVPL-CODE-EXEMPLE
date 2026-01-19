<?php

namespace App\Models\IA\Recorrencia;

use Illuminate\Database\Eloquent\Model;

class Status extends Model {
    protected $fillable = [ 'idcliente','idproduto','status' ];
    protected $guarded = ['idstatus'];
    protected $table = 'ia_recorrencias_status';
    protected $primaryKey = 'idstatus';
    public $timestamps = false;
}