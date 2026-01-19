<?php

namespace App\Models\IA\Demandas;

use Illuminate\Database\Eloquent\Model;

class DemandaHistorico extends Model {
    protected $fillable = [ 'mes','ano','armazem','idproduto','quantidade_venda','valor_venda','nfs_venda','quantidade_compra','valor_compra','nfs_compra','quantidade_devolucao','valor_devolucao','nfs_devolucao' ];
    protected $guarded = ['iddemanda_hist'];
    protected $table = 'ia_demanda_historicos';
    protected $primaryKey = 'iddemanda_hist';
    public $timestamps = false;
}