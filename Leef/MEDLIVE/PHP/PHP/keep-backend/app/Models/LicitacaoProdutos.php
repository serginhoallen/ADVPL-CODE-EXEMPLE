<?php

namespace App\Models;

use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class LicitacaoProdutos extends KeepModel
{
    protected $fillable = [
        'codigo',
        'descricao',
        'cod_licitasys',
        'recno_sb1',
        'idtabela_icm',
        'tabela',
        'compra',
        'recno_sa2',
        'fornecedor',
        'grupo',
        'icms_compra',
        'mc',
        'registro',
        'filial',
        'qtd_embalagem', 'recno_sz4','classe','recno_sz5','subclasse','unidade','unidade2'

    ];
    protected $table = 'licitacao_produtos';
    protected $primaryKey = 'id';
    public $timestamps = false;

    public function tabela_icms() {
        return $this->belongsTo(LicitacaoTabelaICM::class, 'idtabela_icm', 'id');
    }

    public function preferencia() {
        return $this->hasOne(LicitacaoPreferencia::class, 'idproduto');
    }

    
    public function aplicaPreferencia($estado, $credenciados) {
        $produtos = LicitacaoProdutos::where(['recno_sz4' => $this->recno_sz4, 'recno_sz5' => $this->recno_sz5])
            ->whereNotNull(['recno_sz4','recno_sz5'])
            ->whereIn('recno_sa2', $credenciados)
            ->get();
        $vencedor = $this;
        $preferencia = 1000;
        foreach($produtos as $produto) {
            $p = intval(@$produto->preferencia->{strtolower($estado)});
            if ($p > 0 && $p < $preferencia) {
                $preferencia = $p;
                $vencedor = $produto;
            }
        }
        return $vencedor;
    }
}

