<?php

namespace App\Models;

class ContratoArquivo extends KeepModel {
    protected $fillable = ['idusuario','recno_cn9','nome','path','tags'];
    protected $guarded = ['idarquivo'];
    protected $table = 'contrato_arquivos';
    protected $primaryKey = 'idarquivo';
}




