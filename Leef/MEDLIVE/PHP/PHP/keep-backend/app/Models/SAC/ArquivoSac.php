<?php

namespace App\Models\SAC;

use App\Models\KeepModel;

class ArquivoSac extends KeepModel {
    protected $fillable = [ 'idinteracao' , 'idusuario', 'path'];
    protected $guarded = ['idarquivo'];
    protected $table = 'sac_arquivos';
    protected $primaryKey = 'idarquivo';    
}


