<?php

namespace App\Models\SimFrete;

use Illuminate\Database\Eloquent\Model;

class Ocorrencia extends Model {
    protected $fillable = [ 'idocorrenciaext','codigo','tipo','descricao','observacoes','datahora','idnota' ];
    protected $guarded = ['idocorrencia'];
    protected $table = 'simfrete_ocorrencias';
    protected $primaryKey = 'idocorrencia';
    public $timestamps = false;
}


