<?php

namespace App\Models\Protheus;

use Illuminate\Database\Eloquent\Model;

class BI_FATURAMENTO extends Model {
    use \Awobaz\Compoships\Compoships;
    
    protected $fillable = [ 'Ano','Mes','Dia','Quinzena','Trimestre','Segmento','Cliente','Leitos','UF','Cidade','Produto','Grupo',
                            'DataUltCompra','DiasUltCompra','UltimaCompra','Unidade','Fabricante','VendedorInterno',
                            'VendedorExterno','TES','CFOP','Qtde','Faturamento','MargLucroPerc','MargUltCompraPerc','MC',
                            'MCMedio','MargLucro','MargUltCompra','MargCusMedio','CodSegmento','Loja','CodCliente','CustoOper1',
                            'CustoOper2','CodProduto','MPTABA','MPTABB','MPTABC','MPTABD','MPTABE','VlrUnitario',
                            'CodVendedorInterno','DataEmissao','TipoProduto','Classe','NF','Serie','Item','CodFabricante',
                            'Pedido','CLI_CNPJ','CLI_Classe','NumContrato','VlrFrete','CLI_Classif','Empenho','Endereco',
                            'ItemPedido','LojaFabricante','MC3','CustoCompra','CodVendedorExterno' ];
    protected $table = 'BI_FATURAMENTOS';
    protected $connection = 'protheus';
    protected $primaryKey = 'Ano';
    protected $datesCustom = ['DataEmissao'];
    public $timestamps = false;

    public function cliente() {
        return $this->belongsTo(SA1::class, ['CodCliente', 'Loja'], ['A1_COD', 'A1_LOJA']);
    }

    public function scopeAgrupaProdutos($query) {
        $query->select('CodProduto','Produto','UltimaCompra');
        $query->selectRaw("CONCAT(RTRIM(CodProduto),'/',RTRIM(Produto)) AS Descricao, SUM(Qtde) AS Qtde, SUM(Faturamento) AS Faturamento");
        $query->selectRaw('(SELECT TOP 1 VlrUnitario FROM BI_FATURAMENTOS T WHERE T.CodCliente = BI_FATURAMENTOS.CodCliente AND T.Loja = BI_FATURAMENTOS.Loja AND T.CodProduto = BI_FATURAMENTOS.CodProduto) AS VlrUnitario');
        $query->groupBy('CodCliente','Loja','CodProduto','Produto','UltimaCompra');
    }

    public static function boot() {
        parent::boot();
        self::retrieved(function($model){
            foreach ($model->attributes as $key => $value) {
                if (is_string($value)) {
                    $model->attributes[$key] = trim($value);
                }
                if(in_array($key, (@$model->datesCustom ?? []))) {
                    $model->attributes[$key] = date('Y-m-d', strtotime($value));
                }
            }
        });
    }
}

