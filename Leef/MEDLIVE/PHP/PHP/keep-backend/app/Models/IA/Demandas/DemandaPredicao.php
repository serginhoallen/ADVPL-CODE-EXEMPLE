<?php

namespace App\Models\IA\Demandas;

use Illuminate\Database\Eloquent\Model;
use App\Models\IA\Produto;

class DemandaPredicao extends Model{
    protected $fillable = [ 'recno_sb1','idproduto','data','regressao_15','regressao_30','regressao_45','regressao_60' ];
    protected $guarded = ['idpredicao'];
    protected $table = 'ia_demanda_predicoes';
    protected $primaryKey = 'idpredicao';
    public $timestamps = false;

    public function produto() {
        return $this->hasOne(Produto::class, 'idproduto', 'idproduto');
    }
}




