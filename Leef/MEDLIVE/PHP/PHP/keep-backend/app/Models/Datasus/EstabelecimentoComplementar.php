<?php

namespace App\Models\Datasus;

use Illuminate\Database\Eloquent\Model;

class EstabelecimentoComplementar extends Model {
    protected $fillable = [ 'idestabelecimento','idtipo_leito','alta_comp','qtd_existente','qtd_contratada','qtd_sus' ];
    protected $guarded = ['idestab_comlementar'];
    protected $table = 'KEEP_MEDLIVE.dbo.datasus_estabelecimentos_complementares';
    protected $primaryKey = 'idestab_comlementar';
    public $timestamps = false;

    public function tipoLeito() {
        return $this->belongsTo(TipoLeito::class, 'idtipo_leito', 'idtipo_leito');
    }

    public function scopeResumoAgrupado($query) {
        $query->join('datasus_tipos_leitos as l', 'l.idtipo_leito', 'datasus_estabelecimentos_complementares.idtipo_leito');
        $query->select('l.descricao');
        $query->groupBy($query->getQuery()->columns);
        $query->selectRaw('SUM(qtd_sus) AS leitos_sus');
        $query->selectRaw('SUM(qtd_existente) AS leitos_total');
        $query->selectRaw('(SUM(qtd_existente) - SUM(qtd_sus)) AS leitos_par');
    }
}








