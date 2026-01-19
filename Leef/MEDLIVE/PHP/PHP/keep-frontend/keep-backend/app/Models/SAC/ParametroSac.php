<?php

namespace App\Models\SAC;

use App\Models\KeepModel;

class ParametroSac extends KeepModel {
    protected $fillable = [ 'descricao' , 'tipo' ];
    protected $guarded = ['idparametro'];
    protected $table = 'sac_parametros';
    protected $primaryKey = 'idparametro';  
    protected $casts = [
        'idparametro' => 'string',        
    ];
  
}


