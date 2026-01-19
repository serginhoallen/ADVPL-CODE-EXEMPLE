<?php

namespace App\Models\IA\Recorrencia;

use Illuminate\Database\Eloquent\Model;

class Segmento extends Model {
    protected $fillable = [ 'descricao' ];
    protected $guarded = ['idsegmento'];
    protected $table = 'ia_recorrencias_segmentos';
    protected $primaryKey = 'idsegmento';
    public $timestamps = false;
}


