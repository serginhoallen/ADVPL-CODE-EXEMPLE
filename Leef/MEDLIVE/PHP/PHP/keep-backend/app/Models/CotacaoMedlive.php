<?php

namespace App\Models;

class CotacaoMedlive extends BaseModel {
    protected $fillable = ['cliente','cnpj','uf','processo','data_lancamento','data_disputa','numero_casas_decimais','modalidade','url','preco_venda','empresa','lote','item','qtde','codigo','descritivo','valor_compra','mc','valor_referencia','valor_inicial','valor_total_max','valor_minimo','valor_total_min','codigo_original','cotacao','idlicitasys'];
    protected $guarded = ['idmedlive'];
    protected $table = 'cotacao_medlive';
    protected $primaryKey = 'idmedlive';
    public $timestamps = false;

    protected static function booted()
    {
        static::creating(function ($registro) {
            $registro->idmedlive = sha1(uniqid(rand(), true));
        });
    }
}



