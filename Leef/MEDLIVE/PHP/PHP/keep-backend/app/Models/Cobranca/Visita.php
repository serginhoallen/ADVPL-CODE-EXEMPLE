<?php

namespace App\Models\Cobranca;

use Illuminate\Database\Eloquent\Model;

class Visita extends Model {
    protected $fillable = [ 'VIS002_DATA','VIS002_CLIENTE','VIS002_LOJA','VIS002_NOME_CLIENTE','VIS002_NOME_CLIENTE_RED','VIS001_ID','VIS002_VISITADO','VIS002_RELATO','VIS002_TIPO_VISITA','VIS002_DATA_RETORNO',
                            'VIS002_DATA_INC','VIS002_ATIVO','VIS002_CONS_INTERNO','VIS002_CONS_INT_NOME','VIS002_PERG1','VIS002_PERG2','VIS002_PERG3','VIS002_PERG4','VIS002_PERG5','VIS002_PERG6','VIS002_PERG7',
                            'VIS002_PERG8' ];
    protected $guarded = ['VIS002_ID'];
    protected $table = 'VIS002_VISITA';
    protected $primaryKey = 'VIS002_ID';
    protected $connection = 'cobranca';
    protected $appends = ['tipo_desc'];
    public $timestamps = false;

    public function getTipoDescAttribute() {
        switch ($this->VIS002_TIPO_VISITA) {
            case 'F': return 'Follow up'; break;
            case 'V': return 'Visita Agendada'; break;
            case 'P': return 'Padronização'; break;
            case 'R': return 'Reunião'; break;
        }
    }
}


