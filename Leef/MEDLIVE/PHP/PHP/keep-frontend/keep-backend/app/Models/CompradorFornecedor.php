<?php

namespace App\Models;

class CompradorFornecedor extends KeepModel {
    protected $fillable = ['codigo','nome','comprador'];
    protected $guarded = ['id'];
    protected $table = 'comprador_fornecedores';
    protected $primaryKey = 'id';
}




