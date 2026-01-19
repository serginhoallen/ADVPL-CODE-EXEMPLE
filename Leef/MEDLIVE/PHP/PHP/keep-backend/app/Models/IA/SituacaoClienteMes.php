<?php

namespace App\Models\IA;

use Illuminate\Database\Eloquent\Model;
use DB;

class SituacaoClienteMes extends Model {
    protected $fillable = [ 'ano', 'mes', 'idcliente','data','dias_sem_compra','situacao','reativado','bloqueado' ];
    protected $table = 'ia_situacao_clientes_mes';
    public $timestamps = false;

    public function cliente() {
        return $this->belongsTo(Cliente::class, 'idcliente', 'idcliente');
    }

    public function interacoes() {
        return $this->hasMany(InteracaoCliente::class, 'idcliente', 'idcliente');
    }

    /**
     * Historico de situaçoes dos clientes
     */
    public static function historicoPorVendedor($vendedores) {
        $vendedores = "'" . str_replace(',', "','", implode(',', $vendedores)) . "'";
        $sql = "SELECT
            COUNT(a.idcliente) as contador,
            IIF(a.reativado = 'S', 'Reativado', situacao) as situacao,
            DATEFROMPARTS(ano, mes, 1) as mes
        FROM ia_situacao_clientes_mes a
        JOIN ia_clientes c ON (c.idcliente = a.idcliente)
        JOIN PROTHEUS11_PRODUCAO.dbo.SA1010 p ON (p.A1_FILIAL = '01' AND p.A1_COD = c.codigo AND p.A1_LOJA = c.loja AND D_E_L_E_T_ <> '*')
        WHERE ( A1_VEND IN ({$vendedores}) OR A1_VEND2 IN ({$vendedores}) )
            AND a.[data] >= DATEFROMPARTS(YEAR(DATEADD(MONTH, -4, GETDATE())), MONTH(DATEADD(MONTH, -4, GETDATE())), 1)
        GROUP BY situacao, reativado, ano, mes
        ORDER BY ano, mes";
        return DB::connection('intranet')->select(DB::raw($sql));
    }

    public function scopeDoVendedor($query, $vendedor) {
        $query->join('ia_clientes as cli', 'cli.idcliente', 'ia_situacao_clientes_mes.idcliente');
        $query->join(config('database.connections.protheus.database').'.dbo.SA1010 as A1', function($join) use($vendedor) {
            $join->on('cli.codigo', 'A1_COD');
            $join->on('cli.loja', 'A1_LOJA');
            $join->on('A1.D_E_L_E_T_', '<>', DB::raw("'*'"));
            $join->on('A1_MSBLQL', DB::raw("'2'"));
        });
        $query->where(function($q) use($vendedor) {
            if (!is_array($vendedor)) {
                $vendedor = [$vendedor];
            }
            $q->whereIn('A1.A1_VEND', $vendedor)->orWhereIn('A1.A1_VEND2', $vendedor);
        });
    }

    /**
     * Retorna query (alternativa a view vw_carteira_clientes)
     */
    public static function montaTabela($vendedor = null) {
        $dbProtheus = config('database.connections.protheus.database');

        $query = DB::table("$dbProtheus.dbo.SA1010");
        $query->join("$dbProtheus.dbo.SA3010 AS V1", function($join) {
            $join->on('V1.A3_FILIAL', 'A1_FILIAL');
            $join->on('V1.A3_COD', 'A1_VEND');
        });
        $query->leftJoin("$dbProtheus.dbo.SA3010 AS V2", function($join) {
            $join->on('V2.A3_FILIAL', 'A1_FILIAL');
            $join->on('V2.A3_COD', 'A1_VEND2');
        });
        $query->leftJoin("ia_clientes as CL", function($join) {
            $join->on('CL.codigo', 'A1_COD');
            $join->on('CL.loja', 'A1_LOJA');
        });
        $query->leftJoin("ia_situacao_clientes_mes AS CM", function($join) {
            $join->on('CM.idcliente', 'CL.idcliente');
            $join->on('CM.mes', DB::raw("MONTH(GETDATE())"));
            $join->on('CM.ano', DB::raw("YEAR(GETDATE())"));
        });
        
        $joinHistFat = DB::table("$dbProtheus.dbo.SD2010")
            ->whereNotIn('D2_CF', ['5910','5917','5908','5909','5927','5915','5923','5917','5913','5914','5206','5909','5554','5117','5911','5912','5905','5924','5552','6910','6917','6908','6909','6915','6923','6917','6913','6914','6206','6909','6554','6117','5911','6912','6905','6924','6552'])
            ->whereRaw("SD2010.D_E_L_E_T_ <> '*'")
            ->groupBy('D2_CLIENTE','D2_LOJA')
            ->selectRaw("
                D2_CLIENTE,D2_LOJA,
                SUM(D2_VALBRUT) AS FAT_TOTAL, 
                SUM(IIF(D2_EMISSAO <= DATEADD(MONTH, -2, GETDATE()), D2_VALBRUT, 0)) AS FAT_TOTAL_60,
                DATEDIFF(MONTH, MIN(D2_EMISSAO), GETDATE()) AS MESES,
                IIF(DATEDIFF(MONTH, MIN(D2_EMISSAO), GETDATE()) > 0, SUM(D2_VALBRUT)/DATEDIFF(MONTH, MIN(D2_EMISSAO), GETDATE()), 0) AS MEDIA_FAT,
                IIF(DATEDIFF(MONTH, MIN(D2_EMISSAO), GETDATE()) > 2, SUM(IIF(D2_EMISSAO <= DATEADD(MONTH, -2, GETDATE()), D2_VALBRUT, 0))/(DATEDIFF(MONTH, MIN(D2_EMISSAO), GETDATE())-2), 0) AS MEDIA_FAT_60
            ");
        
        $query->leftJoinSub($joinHistFat, 'T', function($join) {
            $join->on('T.D2_CLIENTE', 'A1_COD');
            $join->on('T.D2_LOJA', 'A1_LOJA');
        });

        $query->selectRaw("
            A1_COD AS CODIGO,
            A1_LOJA AS LOJA,
            A1_NOME AS NOME,
            A1_NREDUZ AS NOMEFANTASIA,
            A1_CONTATO AS CONTATO,
            A1_VEND AS CODVENDEDOR,
            A1_VEND2 AS CODVENDEDOREXT,
            V2.A3_NOME AS VENDEDOR2,
            V1.A3_NOME AS VENDEDOR,
            A1_SATIV1 AS CODSEGMENTO,
            CASE WHEN A1_SATIV1 = '000001' THEN 'Público' ELSE 'Privado' END AS SEGMENTO,
            A1_EST AS ESTADO,
            A1_MUN AS CIDADE,
            A1_TEL AS TELEFONE,
            SA1010.R_E_C_N_O_,  
            T.MESES,
            T.FAT_TOTAL,
            T.FAT_TOTAL_60,
            T.MEDIA_FAT,
            T.MEDIA_FAT_60,
            IIF(T.MEDIA_FAT_60 > 0, ((T.MEDIA_FAT/T.MEDIA_FAT_60)-1) * 100, 0) AS PERC_FATURAMENTO,
            CM.situacao AS SITUACAO,
            CM.dias_sem_compra AS DIAS_SEM_COMPRA,
            CL.idcliente
        ");

        $query->whereRaw("SA1010.D_E_L_E_T_ <> '*'");
        $query->where('A1_MSBLQL', '2');

        if ($vendedor) {
            if (!is_array($vendedor)) $vendedor = [$vendedor];
            $query->where(function($q) use($vendedor) {
                $q->whereIn('A1_VEND', $vendedor);
                $q->orWhereIn('A1_VEND2', $vendedor);
            });
        }

        return $query;
        
    }
}






