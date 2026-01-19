<?php

namespace App\Models;

use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class LicitacaoTabelaICM extends KeepModel
{
    protected $fillable = ['tributacao','rs','sc','pr','sp','es','mt','ms','go','df','ac','al','am','ap','ba','ce','ma','mg','ro','pe','pi','rn','rj','se','to','pb','pa'];
    protected $table = 'licitacao_tabelas_icm';
    protected $primaryKey = 'id';
    public $timestamps = false;
}


