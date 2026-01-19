<?php

namespace App\Models\Datasus;

use App\Models\KeepModel as Model;

class TipoLeitoEspecialidade extends Model {
    protected $fillable = [ 'idtipoleit_espec','idespecialidade','idtipo_leito' ];
    protected $table = 'KEEP_MEDLIVE.dbo.datasus_tipoleitos_especialidades';
    protected $primaryKey = 'idtipoleit_espec';
}