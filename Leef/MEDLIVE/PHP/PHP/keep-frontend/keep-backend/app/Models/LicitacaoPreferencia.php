<?php

namespace App\Models;

use App\Helpers\BuilderTrait;

class LicitacaoPreferencia extends KeepModel {
    use BuilderTrait;

    protected $fillable = ['idproduto','ac','al','ap','am','ba','ce','df','es','go','ma','mt','ms','mg','pa','pb','pr','pe','pi','rj','rn','rs','ro','rr','sc','sp','se','to'];
    protected $table = 'licitacao_preferencias';
    protected $primaryKey = 'id';
    public $timestamps = false;
    protected $filtros = ['produto.descricao','produto.classe','produto.subclasse','produto.cod_licitasys'];

    public function produto() {
        return $this->belongsTo(LicitacaoProdutos::class, 'idproduto', 'id');
    }

    public function scopeOrderProduto($query, $campo, $direcao = 'asc') {
        if (!$this->isJoined($query, 'licitacao_produtos')) {
            $query->leftJoin('licitacao_produtos', 'licitacao_produtos.id', 'licitacao_preferencias.idproduto');
        }
        $query->orderBy('licitacao_produtos.' . $campo, $direcao);
    }
}


