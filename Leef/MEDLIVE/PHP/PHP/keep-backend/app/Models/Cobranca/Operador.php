<?php

namespace App\Models\Cobranca;

use Illuminate\Database\Eloquent\Model;

class Operador extends Model {
    protected $fillable = [ 'COB001_NOME','COB001_NOME_REDUZ','COB001_DATA_INC','COB001_ATIVO','COB001_SENHA','COB001_PERFIL','COB001_PERMITE_CONCLUIR','COB001_PERMITE_AVALIAR','COB001_PERMITE_ATU_CONTATO','COB001_PERMITE_VIS_AVAL','COB001_PERMITE_ATU_PROCESSO','COB001_PERMITE_PESQ_OCOR','COB001_PERMITE_NOTIFICAR','COB001_EMAIL','COB001_PERMITE_LIBERAR' ];
    protected $guarded = ['COB001_ID'];
    protected $table = 'COB001_OPERADOR';
    protected $primaryKey = 'COB001_ID';
    protected $connection = 'cobranca';
    public $timestamps = false;
}


