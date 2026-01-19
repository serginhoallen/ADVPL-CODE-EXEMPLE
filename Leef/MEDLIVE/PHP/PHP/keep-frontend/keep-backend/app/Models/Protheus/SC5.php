<?php
/**
 * Cabeçalho Pedidos de venda
 */

namespace App\Models\Protheus;

use DB;
use Carbon\Carbon;

class SC5 extends Protheus {
    protected $fillable = [ 'C5_FILIAL','C5_NUM','C5_TIPO','C5_INDPRES','C5_CLIENTE','C5_LOJACLI','C5_LOJAENT','C5_CLIENT','C5_TRANSP','C5_TIPOCLI','C5_CONDPAG','C5_TABELA','C5_VEND1','C5_COMIS1',
                            'C5_VEND2','C5_COMIS2','C5_VEND3','C5_COMIS3','C5_VEND4','C5_COMIS4','C5_VEND5','C5_COMIS5','C5_DESC1','C5_DESC2','C5_DESC3','C5_DESC4','C5_BANCO','C5_DESCFI',
                            'C5_EMISSAO','C5_COTACAO','C5_PARC1','C5_DATA1','C5_PARC2','C5_DATA2','C5_PARC3','C5_DATA3','C5_PARC4','C5_DATA4','C5_TPFRETE','C5_FRETE','C5_DESPESA','C5_FRETAUT',
                            'C5_REAJUST','C5_MOEDA','C5_SEGURO','C5_PESOL','C5_PBRUTO','C5_REIMP','C5_REDESP','C5_VOLUME1','C5_VOLUME2','C5_VOLUME3','C5_VOLUME4','C5_ESPECI1','C5_ESPECI2',
                            'C5_ESPECI3','C5_ESPECI4','C5_ACRSFIN','C5_MENNOTA','C5_INCISS','C5_LIBEROK','C5_OK','C5_NOTA','C5_SERIE','C5_MENNOT1','C5_OS','C5_MENPAD','C5_KITREP','C5_TIPLIB',
                            'C5_TXMOEDA','C5_DESCONT','C5_PEDEXP','C5_TPCARGA','C5_DTLANC','C5_PDESCAB','C5_BLQ','C5_FORNISS','C5_CONTRA','C5_VLR_FRT','C5_MDCONTR','C5_MDNUMED','C5_GERAWMS',
                            'C5_MDPLANI','C5_SOLFRE','C5_FECENT','C5_SOLOPC','C5_SUGENT','C5_CODED','C5_ORCRES','C5_NUMPR','C5_ESTPRES','C5_OBRA','C5_MUNPRES','C5_ORIGEM','C5_RECISS','C5_NUMENT',
                            'C5_DESCMUN','C5_RECFAUT','C5_NFSUBST','C5_SERSUBS','C5_VEICULO','C5_TXREF','C5_DTTXREF','C5_NATUREZ','C5_PREPEMB','C5_MOEDTIT','C5_NTEMPEN','C5_TIPOBRA','D_E_L_E_T_',
                            'R_E_C_N_O_','R_E_C_D_E_L_','C5_MAVISO','C5_MAVISOF','C5_EMPENH','C5_IDBION','C5_MNVEND','C5_MNOME','C5_USERLGI','C5_APTOFAT','C5_MFIDELI','C5_MSIGLAF','C5_MPEDFID',
                            'C5_MFRETE','C5_DTESERV','C5_PROMO','C5_MHREMIS','C5_MJUSFRT','C5_MMELFRT','C5_MMELTRA','C5_MSFRETE','C5_MSDIF','C5_MSFDIF','C5_MTPOPER','C5_MTUDOF','C5_MPEDTD',
                            'C5_CLIINT','C5_CGCINT','C5_IMINT','C5_CLIRET','C5_LOJARET','C5_MBLQSF','C5_MLAUDO','C5_MSBLQL','C5_TPCOMPL','C5_REMCTR','C5_REMREV','C5_TABTRF','C5_CODEMB',
                            'C5_PEDECOM','C5_RASTR','C5_STATUS','C5_CODSAF','C5_TRCNUM','C5_FILGCT','C5_CNO','C5_ECSEDEX','C5_ECVINCU','C5_ARTOBRA','C5_SLENVT','C5_RET20G','C5_PLACA2',
                            'C5_PLACA1','C5_MODANP','C5_CODVGLP','C5_CODMOT','C5_ECPRESN','C5_VOLTAPS','C5_SDOCSUB','C5_SDOC','C5_FRTCFOP','C5_UFDEST','C5_CMUNOR','C5_CMUNDE','C5_UFORIG',
                            'C5_MDTLIM','C5_BOMPARA','C5_TPBLQ' ];
    protected $table = 'SC5010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    protected $datesCustom = ['C5_EMISSAO'];
    public $timestamps = false;

    /**
     * Relations
     */
    public function SC6() {
        return $this->hasMany(SC6::class, ['C6_FILIAL','C6_NUM'],['C5_FILIAL','C5_NUM']);
    }

    public function itens() {
        return $this->hasMany(SC6::class, ['C6_FILIAL','C6_NUM'],['C5_FILIAL','C5_NUM']);
    }

    public function SC9() {
        return $this->hasMany(SC9::class, ['C9_FILIAL', 'C9_PEDIDO'], ['C5_FILIAL', 'C5_NUM']);
    }

    public function SA1() {
        return $this->belongsTo(SA1::class, ['C5_CLIENTE', 'C5_LOJACLI'], ['A1_COD', 'A1_LOJA']);
    }

    public function vendedor() {
        return $this->belongsTo(SA3::class, ['C5_VEND1'], ['A3_COD']);
    }

    public function itensnota() {
        return $this->hasMany(SD2::class, ['D2_FILIAL','D2_PEDIDO'], ['C5_FILIAL', 'C5_NUM']);
    }

    public function transportadora() {
        return $this->belongsTo(SA4::class, ['C5_TRANSP'],['A4_COD']);
    }

    public function cliente() {
        return $this->belongsTo(SA1::class, ['C5_CLIENTE', 'C5_LOJACLI'], ['A1_COD', 'A1_LOJA']);
    }

    public function fornecedor() {
        return $this->belongsTo(SA2::class, ['C5_CLIENTE', 'C5_LOJACLI'], ['A2_COD', 'A2_LOJA']);
    }

    /**
     * Métodos estáticos
     */
    public static function posicao($vendedor, $dataini, $datafim, $segmento = '') {
        $whereVendedor = '';
        if (!empty($vendedor)) {
            $whereVendedor = " AND C5_VEND1 = '{$vendedor}'";
        }
        $whereSegmento = "";	
		if ($segmento == "000001") {
            $whereSegmento = " AND (C5_MDCONTR <> '' OR C5_EMPENH <> '') ";
        } else if ($segmento == "000002") {
            $whereSegmento = " AND C5_MDCONTR = '' AND C5_EMPENH = '' ";
        }
            
        $sql = "SELECT distinct
                    CASE 
                        WHEN C5_LIBEROK='' THEN '1' 
                        WHEN C5_LIBEROK='S' AND C6_NOTA='' THEN '2' 
                        WHEN C5_LIBEROK='S' AND C6_NOTA<>'' THEN '3' 
                    END STATUS, 
                    C6_NUM,
                    C5_EMISSAO EMISSAO, 
                    C6_ENTREG ENTREGA, 
                    C6_PRODUTO,
                    C6_ITEM,					
                    C5_MNOME,
                    A1_MUN,
                    A1_EST,
                    A1_SATIV1,
                    C5_MNVEND,
                    C6_VALOR,
                    C6_NOTA,
                    C5_TIPO,
                    C6_QTDVEN,
                    C6_QTDENT,
                    C6_BLQ,
                    C5_NOTA,
                    case when SC9010.D_E_L_E_T_ = '*' then 'd'
                        when SC9010.D_E_L_E_T_ IS NULL  then 'n'
                        when SC9010.D_E_L_E_T_=''  then C9_IDDCF
                    end C9_TESTE,
                    COALESCE(C9_PRCVEN, 0) AS C9_PRCVEN,
                    COALESCE(C9_QTDLIB, 0) AS C9_QTDLIB,
                    CASE 
                        WHEN SUM(C6_MPERCS2) <> 0 THEN (SUM((C6_VALOR*(C6_MPERCS2/100)))/SUM(C6_VALOR)*100) 
                    END AS MPERCS, SC9010.R_E_C_N_O_
                    FROM SC5010 WITH (NOLOCK)
                    INNER JOIN SC6010 WITH (NOLOCK) ON
                        C5_FILIAL = C6_FILIAL
                        AND C5_NUM = C6_NUM
                        AND SC6010.D_E_L_E_T_  <> '*'
                        AND SC6010.C6_CF NOT IN ('5551','6551','5556','6556','5206','6206','5949','6949')
                    JOIN SD2010 WITH (NOLOCK) ON
                        D2_FILIAL = C6_FILIAL
                        AND D2_PEDIDO = C6_NUM
                        AND D2_ITEM = C6_ITEM
                        AND SD2010.D_E_L_E_T_ <> '*'
                    LEFT JOIN SF4010 WITH (NOLOCK) ON
                        F4_CODIGO = C6_TES
                        AND F4_FILIAL = '01'
                        AND F4_DUPLIC = 'S'
                        AND SF4010.D_E_L_E_T_  <> '*'
                    INNER JOIN SA1010 sa1 WITH (NOLOCK) ON
                        sa1.A1_COD = C5_CLIENTE
                        AND sa1.A1_LOJA = C5_LOJACLI
                        AND sa1.A1_FILIAL = '01'
                        AND sa1.D_E_L_E_T_  <> '*'
                    LEFT JOIN SC9010 WITH (NOLOCK) ON
                        C9_FILIAL = C6_FILIAL
                        AND C9_PEDIDO = C6_NUM
                        AND C9_PRODUTO = C6_PRODUTO
                        AND C9_ITEM = C6_ITEM
                        AND SC9010.D_E_L_E_T_  <> '*'
                    WHERE 
                        SC5010.D_E_L_E_T_ = ''
                        AND COALESCE(C9_QTDLIB, 0) >= 0
                    AND CAST(C5_EMISSAO AS DATE) BETWEEN '{$dataini}' AND '{$datafim}'
                    {$whereVendedor}
                    {$whereSegmento}	
                GROUP BY C5_LIBEROK, C6_NOTA, C6_NUM,
                    C5_EMISSAO, 
                    C6_ENTREG, 
                    C6_PRODUTO,
                    C6_ITEM,					
                    C5_MNOME,
                    A1_MUN,
                    A1_EST,
                    A1_SATIV1,
                    C5_MNVEND,
                    C6_VALOR,
                    C6_NOTA,
                    C5_TIPO,
                    C6_QTDVEN,
                    C6_QTDENT,
                    C6_BLQ,
                    C5_NOTA, C9_IDDCF, C9_PRCVEN, C9_QTDLIB, SC9010.D_E_L_E_T_, SC9010.R_E_C_N_O_--, C9_BLCRED
                ORDER BY C6_NUM, C6_PRODUTO, SC9010.R_E_C_N_O_ DESC";
        return DB::connection('protheus')->select(DB::raw($sql));
    }

    public static function posicaoBloqueados($dataini, $datafim) {
        $query = "SELECT C9_PEDIDO
					FROM SC9010 WITH (NOLOCK)
					WHERE 
						C9_FILIAL = '0101'
						AND C9_BLCRED='01'
						AND CAST(C9_DATENT AS DATE) BETWEEN '{$dataini}' AND '{$datafim}'
                        AND D_E_L_E_T_ = ''";	
        return DB::connection('protheus')->select(DB::raw($query));
    }

    public static function vendasClasse($vendedores) {
        $vendedores = "'" . str_replace(',', "','", implode(',', $vendedores)) . "'";
        $sql = "SELECT BM_DESC, CAST(SUM(C6_VALOR) AS NUMERIC(15,2)) AS VALOR
            FROM SC5010
            JOIN SC6010 ON C6_FILIAL = C5_FILIAL AND C5_NUM = C6_NUM AND SC6010.D_E_L_E_T_  <> '*'
            JOIN SB1010 ON B1_FILIAL = C6_FILIAL AND B1_COD = C6_PRODUTO AND SB1010.D_E_L_E_T_  <> '*'
            JOIN SBM010 ON BM_FILIAL = B1_FILIAL AND BM_GRUPO = B1_GRUPO
            WHERE C5_VEND1 IN ({$vendedores}) OR C5_VEND2 IN ({$vendedores})
            AND SC5010.D_E_L_E_T_  <> '*'
            GROUP BY BM_DESC";
        return DB::connection('protheus')->select(DB::raw($sql));
    }

    /**
     * Escopo
     */
    public function scopeAbertos($query) {
        $query->whereRaw("NOT(C5_NOTA <> '' AND C5_LIBEROK = 'E' AND C5_BLQ = '')");
    }

    /**
     * Pedido
     */
    public function scopeNumNF($query) {
        $query->selectRaw("COALESCE((SELECT TOP 1 D2_DOC FROM SD2010 WHERE D2_FILIAL = C5_FILIAL AND D2_PEDIDO = C5_NUM AND D_E_L_E_T_ <> '*'), '') as nf");
    }

    /**
     * Resumo de vendas
     */
    public static function resumoVendas(Carbon $dataini = null, Carbon $datafim = null, $vendedores = null) {
        $query = SC5::noLock()
            ->join('SA1010', function($join) { $join->on('A1_FILIAL', DB::raw('01'))->on('A1_COD', 'C5_CLIENTE')->on('A1_LOJA', 'C5_LOJACLI'); })
            ->join('SC6010', function($join) { $join->on('C6_FILIAL', 'C5_FILIAL')->on('C6_NUM', 'C5_NUM')->on('SC6010.D_E_L_E_T_', '<>', DB::raw("'*'")); })
            ->select('C5_CLIENTE AS cliente', 'C5_LOJACLI as loja', 'A1_NOME as nome', 'C5_NUM as pedido', DB::raw('SUM(C6_VALOR) as valor'))
            ->groupBy('C5_CLIENTE', 'C5_LOJACLI', 'A1_NOME', 'C5_NUM');
        if ($dataini && $datafim) {
            $query->whereBetween('C5_EMISSAO', [ $dataini->format('Ymd'), $datafim->format('Ymd') ]);
        } else if ($dataini && !$datafim) {
            $query->where('C5_EMISSAO', $dataini->format('Ymd'));
        }

        if ($vendedores) {
            $query->where(function($q) use($vendedores) {
                $q->whereIn('C5_VEND1', $vendedores);
                $q->orWhereIn('C5_VEND2', $vendedores);
            });
        }

        return $query->get();
    }
}
