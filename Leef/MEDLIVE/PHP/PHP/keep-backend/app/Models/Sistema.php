<?php

namespace App\Models;

class Sistema extends BaseModel {
    protected $fillable = [ 'descricao','url','renovacao_senha' ];
    protected $guarded = ['id'];
    protected $table = 'sistemas';
    protected $primaryKey = 'id';
}