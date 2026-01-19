<?php

namespace App\Models\IA\Demandas;

use Illuminate\Database\Eloquent\Model;
use App\Models\IA\Produto;

class DemandaPredicaoMes extends Model{
    protected $fillable = [ 'ano','mes','recno_sb1','idproduto','regressao_1','regressao_2','regressao_3','regressao_4','regressao_5','regressao_6' ];
    protected $guarded = ['idpredicao_mes'];
    protected $table = 'ia_demanda_predicoes_mes';
    protected $primaryKey = 'idpredicao_mes';
    public $timestamps = false;

    public function produto() {
        return $this->hasOne(Produto::class, 'idproduto', 'idproduto');
    }
}

