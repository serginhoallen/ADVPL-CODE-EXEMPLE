<?php

namespace App\Models\Cobranca;

use Illuminate\Database\Eloquent\Model;

class AnaliseCredito extends Model {
    protected $fillable = [ 'COB009_DATA','COB009_CLIENTE','COB009_LOJA','COB009_NOME_CLIENTE','COB009_NOME_CLIENTE_RED','COB001_ID','COB009_TEXTO','COB009_TIPO','COB009_DATA_INC','COB009_ATIVO' ];
    protected $guarded = ['COB009_ID'];
    protected $table = 'COB009_ANALISE_CREDITO';
    protected $primaryKey = 'COB009_ID';
    protected $connection = 'cobranca';
    public $timestamps = false;

    public function operador() {
        return $this->belongsTo(Operador::class, 'COB001_ID', 'COB001_ID');
    }
}


