<?php

namespace App\Models;
use DB;

use App\Models\Protheus\Z07;

class CotacaoLicitaSys extends BaseModel
{
    protected $fillable = [
        'idcotacao_licitasys',
        'regiao',
        'idlicitasys',
        'cnpj',
        'licitador',
        'uf',
        'municipio',
        'populacao_municipal',
        'classificacao_licitador',
        'numero_edital',
        'numero_processo',
        'objeto',
        'modalidade',
        'nome_site',
        'url_site',
        'identificador',
        'tipo',
        'contem_itens_mand_jud',
        'prazo_edital',
        'dthr_certame',
        'obs_edital',
        'lote',
        'item',
        'produto_licitado',
        'complemento',
        'quantidade',
        'preco_ref_unitario',
        'preco_ref_total',
        'mandado_judicial',
        'numero_edital_original',
        'produto_candidato',
        'descricao',
        'formato',
        'caracteristicas',
        'apresentacao',
        'via_administracao',
        'preco_unitario_cliente',
        'montante_oportunidade',
        'codigo_produto',
        'fornecedor',
        'grupo',
        'comentario',
        'substancia',
        'verificar',
        'classificacao_abc',
        'codigo_item_padrao',
        'quantidade_original',
        'prazo_validade_contrato',
        'conversao',
        'repeticao',
        'exclusivo_epp'
    ];
    protected $table = 'cotacao_licitasys';
    protected $primaryKey = 'idcotacao_licitasys';
    public $timestamps=false;
    public $incrementing = false;

    public $casas_deciamais = 2;
    public $mc = null;

    public function produto() {
        return $this->belongsTo(LicitacaoProdutos::class, 'codigo_produto', 'codigo');
    }

    /**
     * Licitações importação cotação Licitasys - método para gerar a chave primária idcotacao_licitasys.
     */
    protected static function booted()
    {
        static::creating(function ($importacao) {
            $importacao->idcotacao_licitasys = $importacao->idlicitasys . "_" . sha1(uniqid(rand(), true));
        });
    }

    /**
     * Licitações importação cotação Licitasys - consulta o icms de venda referente a um estado.
     */
    public static function getIcmsVenda($uf, $idicms) {
        return DB::table('licitacao_tabelas_icm')
        ->select(DB::raw($uf." as icms_venda"))
        ->where('id', '=', $idicms)
        ->get();
    }


    /**
     * Adiciona dados do produto à consulta
     */
    public function scopeDadosProduto($query) {
        $query->leftJoin('licitacao_produtos', 'cotacao_licitasys.codigo_produto', '=', 'licitacao_produtos.codigo');
        $query->addSelect('licitacao_produtos.descricao', 'licitacao_produtos.compra', 'licitacao_produtos.grupo', 'licitacao_produtos.mc', 'licitacao_produtos.icms_compra', 'licitacao_produtos.idtabela_icm');
    }

    public function getValorMinimoAttribute() {
        $icms_venda = @$this->produto->tabela_icms->{strtolower($this->regiao)};
        $obj = $this;
        $primeiraParte = floatval(@$obj->produto->compra) - (floatval(@$obj->produto->icms_compra/100) * floatval(@$obj->produto->compra));
        $segundaParte = 1 - floatval(@$obj->mc ? $obj->mc/100 : @$obj->produto->mc/100)  - floatval(@$icms_venda/100);
        if($segundaParte === 0){
            return 0.00;
        } else {
            return $primeiraParte / $segundaParte;
        }
    }

    public function getValorInicialAttribute() {
        $icms_venda = @$this->produto->tabela_icms->{strtolower($this->regiao)};
        $anvisa = Z07::where('Z07_REGIST', @$this->produto->registro)->first();
        if (!$icms_venda || !$anvisa) {
            return 0;
        }
        if ($anvisa->CONFAZ == 'T' || $anvisa->ICMS0 == 'T') {
            if ($this->mandado_judicial == 'SIM') {
                return $anvisa->Z07_PG00;
            }
            return $anvisa->Z07_PF00;
        }
        switch ($this->modalidade) {
            case 'Pregão Eletrônico':
                $vlranvisa = $anvisa->{'Z07_PF'. somenteNumeros($icms_venda)};
                return $vlranvisa / (@$this->produto->qtd_embalagem ?? 1);
            case 'Geral':
                if ($this->mandado_judicial == 'SIM') {
                    $vlranvisa = $anvisa->{'Z07_PG'. somenteNumeros($icms_venda)};
                } else {
                    $vlranvisa = $anvisa->{'Z07_PF'. somenteNumeros($icms_venda)};
                }
                return $vlranvisa / (@$this->produto->qtd_embalagem ?? 1);
            case 'Presencial':
                if ($this->mandado_judicial == 'SIM') {
                    $vlranvisa = $anvisa->{'Z07_PG'. somenteNumeros($icms_venda)};
                } else {
                    $vlranvisa = $anvisa->{'Z07_PF'. somenteNumeros($icms_venda)};
                }
                $vlranvisa = $vlranvisa / (@$this->produto->qtd_embalagem ?? 1);
                $random = mt_rand(9 * (10^$this->casas_deciamais), 10 * (10^$this->casas_deciamis)) / (10^$this->casas_deciamais);
                $valor = $this->valor_minimo + ($this->valor_minimo * ($random/100));
                $valor = $valor > $vlranvisa ? $vlranvisa : $valor;
                return $valor;
            case 'Fechado':
                $primeiraParte = floatval(@$this->produto->compra) - (floatval(@$this->produto->icms_compra/100) * floatval(@$this->produto->compra));
                $segundaParte = 1 - floatval(@$this->mc ? $this->mc/100 : @$this->produto->mc/100)  - floatval(@$icms_venda/100);
                if($segundaParte === 0){
                    return 0.00;
                } else {
                    return $primeiraParte / $segundaParte;
                }
        }
        return 0;
    }
}
