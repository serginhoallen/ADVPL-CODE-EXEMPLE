<?php

namespace App\Models\IA;

use Illuminate\Database\Eloquent\Model;

use DB;

class SituacaoCliente extends Model {
    protected $fillable = [ 'idcliente','data','dias_sem_compra','situacao' ];
    protected $guarded = ['id'];
    protected $table = 'ia_situacao_clientes';
    protected $primaryKey = 'id';
    public $timestamps = false;

    public function cliente() {
        return $this->belongsTo(Cliente::class, 'idcliente', 'idcliente');
    }

    /**
     * Métodos estáticos
     */

    /**
     * Ultimos status dos clientes do vendedor
     */
    public static function resumoPorVendedor($vendedores) {
        $vendedores = "'" . str_replace(',', "','", implode(',', $vendedores)) . "'";
        $sql = "SELECT DISTINCT
                    a.idcliente,
                    situacao,
                    c.codigo,
                    c.loja,
                    c.nome,
                    c.telefone,
                    p.R_E_C_N_O_ 
                FROM ia_situacao_clientes a
                JOIN ia_clientes c ON (c.idcliente = a.idcliente)
                JOIN PROTHEUS11_PRODUCAO.dbo.SA1010 p ON (p.A1_FILIAL = '01' AND p.A1_COD = c.codigo AND D_E_L_E_T_ <> '*')
                WHERE 
                    data = (SELECT max(data) from ia_situacao_clientes i where i.idcliente = a.idcliente)
                    AND ( A1_VEND IN ({$vendedores}) OR A1_VEND2IN ({$vendedores}}) )";
        return DB::connection('intranet')->select(DB::raw($sql));
    }

    /**
     * Historico de situaçoes dos clientes
     */
    public static function historicoPorVendedor($vendedor) {
        $sql = "SELECT DISTINCT
                    COUNT(DISTINCT a.idcliente) as contador,
                    situacao,
                    DATEFROMPARTS(YEAR([data]), MONTH([data]), 1) as mes
                FROM ia_situacao_clientes a
                JOIN ia_clientes c ON (c.idcliente = a.idcliente)
                JOIN PROTHEUS11_PRODUCAO.dbo.SA1010 p ON (p.A1_FILIAL = '01' AND p.A1_COD = c.codigo AND p.A1_LOJA = c.loja AND D_E_L_E_T_ <> '*')
                WHERE A1_VEND = '{$vendedor}'
                    AND a.[data] >= DATEFROMPARTS(YEAR(DATEADD(MONTH, -4, GETDATE())), MONTH(DATEADD(MONTH, -4, GETDATE())), 1)
                GROUP BY situacao, DATEFROMPARTS(YEAR([data]), MONTH([data]), 1)
                ORDER BY DATEFROMPARTS(YEAR([data]), MONTH([data]), 1)";
        return DB::connection('intranet')->select(DB::raw($sql));
    }
}






