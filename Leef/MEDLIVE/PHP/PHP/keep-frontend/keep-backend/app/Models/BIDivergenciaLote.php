<?php

namespace App\Models;

class BIDivergenciaLote extends BaseModel {
    protected $fillable = ['ordem','cod_produto','lote','desc_produto'];
    protected $guarded = ['id'];
    protected $table = 'bi_divergencia_lote';
    protected $primaryKey = 'id';
}