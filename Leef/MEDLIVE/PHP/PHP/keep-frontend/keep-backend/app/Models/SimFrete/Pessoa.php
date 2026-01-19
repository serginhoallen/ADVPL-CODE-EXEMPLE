<?php

namespace App\Models\SimFrete;

use Illuminate\Database\Eloquent\Model;

class Pessoa extends Model {
    protected $fillable = [ 'nome', 'cpfcnpj' ];
    protected $guarded = ['idpessoa'];
    protected $table = 'simfrete_pessoas';
    protected $primaryKey = 'idpessoa';
    public $timestamps = false;
}
