<?php

namespace App\Models\IA\Demandas;

use Illuminate\Database\Eloquent\Model;
use App\Models\IA\Produto;
use DB;

class Demanda extends Model{
    protected $fillable = [ 'idproduto','pos_ipi','valor','saldo','qtd_enderecar','qtd_entrada_prev','qtd_pedido_venda','qtd_reserva','saldo_disponivel','valor_disponivel','ultima_compra',
                            'vlr_ult_compra','sugestao_compra','quantidade_compra' ];
    protected $guarded = ['iddemanda'];
    protected $table = 'ia_demandas';
    protected $primaryKey = 'iddemanda';
    public $timestamps = false;

    public function historico() {
        return $this->hasMany(DemandaHistorico::class, 'idproduto', 'idproduto');
    }

    public function produto() {
        return $this->hasOne(Produto::class, 'idproduto', 'idproduto');
    }

    public function scopePrevisaoVenda($query){
        $query->leftJoin('ia_demanda_predicoes as a', function($join){
            $join->on('a.idproduto', 'ia_demandas.idproduto');
            $join->on('a.data', DB::raw("'".date('Y-m-d')."'"));
        });
        $query->addSelect('a.regressao_15','a.regressao_30','a.regressao_45','a.regressao_60');
    }
}



