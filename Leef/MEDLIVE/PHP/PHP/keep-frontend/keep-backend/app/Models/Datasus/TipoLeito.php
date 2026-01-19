<?php

namespace App\Models\Datasus;

use Illuminate\Database\Eloquent\Model;
use App\Models\Datasus\Especialidade;

class TipoLeito extends Model {
    protected $fillable = [ 'idtipo_leito','descricao','tipo' ];
    protected $table = 'KEEP_MEDLIVE.dbo.datasus_tipos_leitos';
    protected $primaryKey = 'idtipo_leito';
    public $timestamps = false;

    public function especialidade() {
        return $this->hasOneThrough(Especialidade::class, TipoLeitoEspecialidade::class, 'idtipo_leito', 'idespecialidade', 'idtipo_leito', 'idespecialidade');
    }
}