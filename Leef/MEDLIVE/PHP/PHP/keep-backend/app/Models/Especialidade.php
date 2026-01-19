<?php

namespace App\Models;

use App\Models\Datasus\Especialidade as DatasusEsp;

class Especialidade extends KeepModel {
    protected $fillable = ['descricao'];
    protected $guarded = ['id'];
    protected $table = 'especialidades';
    protected $primaryKey = 'id';

    public function produtos() {
        return $this->hasMany(EspecialidadeXProduto::class, 'idespecialidade');
    }

    public function datasus() {
        return $this->hasManyThrough(DatasusEsp::class, EspecialidadeXDatasus::class, 'idespecialidade_medlive','idespecialidade','id','id');
    }
}


