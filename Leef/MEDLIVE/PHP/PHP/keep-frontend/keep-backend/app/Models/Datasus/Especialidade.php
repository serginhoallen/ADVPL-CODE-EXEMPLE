<?php

namespace App\Models\Datasus;

use App\Models\KeepModel;

class Especialidade extends KeepModel {
    protected $fillable = ['descricao','idtipo_leito'];
    protected $guarded = ['idespecialidade'];
    protected $table = 'datasus_especialidades';
    protected $primaryKey = 'idespecialidade';

    public function tipoLeitos() {
        return $this->hasManyThrough(TipoLeito::class, TipoLeitoEspecialidade::class, 'idespecialidade', 'idtipo_leito', 'idespecialidade', 'idtipo_leito');
    }

    public function tipoLeitoEspecialidade() {
        return $this->hasMany(TipoLeitoEspecialidade::class, 'idespecialidade', 'idespecialidade');
    }
}
