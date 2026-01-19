<?php
/**
 * Itens de NF de Saida
 */

namespace App\Models\Protheus;

use DB;

class SD2 extends Protheus {
    protected $fillable = [ 'D2_FILIAL','D2_ITEM','D2_COD','D2_UM','D2_SEGUM','D2_QUANT','D2_PRCVEN','D2_TOTAL','D2_VALIPI','D2_VALICM','D2_TES','D2_CF','D2_DESC','D2_IPI','D2_PICM',
                            'D2_VALCSL','D2_CONTA','D2_PESO','D2_OP','D2_PEDIDO','D2_ITEMPV','D2_CLIENTE','D2_LOJA','D2_LOCAL','D2_DOC','D2_SERIE','D2_GRUPO','D2_TP','D2_EMISSAO',
                            'D2_CUSTO1','D2_CUSTO2','D2_CUSTO3','D2_CUSTO4','D2_CUSTO5','D2_PRUNIT','D2_QTSEGUM','D2_NUMSEQ','D2_EST','D2_DESCON','D2_TIPO','D2_NFORI','D2_SERIORI',
                            'D2_QTDEDEV','D2_VALDEV','D2_ORIGLAN','D2_BRICMS','D2_BASEORI','D2_BASEICM','D2_VALACRS','D2_IDENTB6','D2_CODISS','D2_GRADE','D2_SEQCALC','D2_ICMSRET',
                            'D2_COMIS1','D2_COMIS2','D2_COMIS3','D2_COMIS4','D2_COMIS5','D2_LOTECTL','D2_NUMLOTE','D2_DTVALID','D2_DESCZFR','D2_PDV','D2_NUMSERI','D2_DTLCTCT','D2_CUSFF1',
                            'D2_CUSFF2','D2_CUSFF3','D2_CUSFF4','D2_CUSFF5','D2_CLASFIS','D2_BASIMP1','D2_REMITO','D2_SERIREM','D2_BASIMP2','D2_BASIMP3','D2_ITEMREM','D2_BASIMP4',
                            'D2_BASIMP5','D2_BASIMP6','D2_VALIMP1','D2_VALIMP2','D2_VALIMP3','D2_VALIMP4','D2_VALIMP5','D2_VALIMP6','D2_ITEMORI','D2_CODFAB','D2_LOJAFA','D2_ALQIMP1',
                            'D2_ALQIMP2','D2_ALQIMP3','D2_ALQIMP4','D2_ALQIMP5','D2_ALQIMP6','D2_ESPECIE','D2_CCUSTO','D2_ITEMCC','D2_LOCALIZ','D2_ENVCNAB','D2_ALIQINS','D2_ABSCINS',
                            'D2_VCAT156','D2_VLIMPOR','D2_PREEMB','D2_ALIQISS','D2_BASEIPI','D2_BASEISS','D2_VALISS','D2_SEGURO','D2_VALFRE','D2_TPDCENV','D2_DESPESA','D2_OK','D2_CLVL',
                            'D2_BASEINS','D2_ICMFRET','D2_SERVIC','D2_STSERV','D2_VALINS','D2_PROJPMS','D2_EDTPMS','D2_TASKPMS','D2_LICITA','D2_VARPRUN','D2_FORMUL','D2_TIPODOC','D2_VAC',
                            'D2_TIPOREM','D2_QTDEFAT','D2_QTDAFAT','D2_SEQUEN','D2_POTENCI','D2_TPESTR','D2_VALBRUT','D2_REGWMS','D2_DTDIGIT','D2_NUMCP','D2_CUSRP1','D2_CUSRP2','D2_CUSRP3',
                            'D2_CUSRP4','D2_CUSRP5','D2_SITTRIB','D2_NFCUP','D2_BASEPS3','D2_ALIQPS3','D2_VALPS3','D2_CFPS','D2_DESCICM','D2_BASECF3','D2_ALIQCF3','D2_VALCF3','D2_BASEIRR',
                            'D2_CODROM','D2_ESTCRED','D2_UFERMS','D2_PRFDSUL','D2_VALFDS','D2_TRT','D2_PRUNDA','D2_VALTST','D2_ALIQTST','D2_BASETST','D2_ALQIRRF','D2_ORDSEP','D2_DESCZFP',
                            'D2_DESCZFC','D2_BASECOF','D2_BASECSL','D2_BASEPIS','D2_VALCOF','D2_VALIRRF','D2_ABATMAT','D2_ALIQINA','D2_BASEINA','D2_VALINA','D2_ABATISS','D2_DTFIMNT',
                            'D2_GRUPONC','D2_CNATREC','D2_TNATREC','D2_ESTOQUE','D2_FCICOD','D2_IDSF7','D2_IDSF4','D2_IDSBZ','D2_IDSB5','D2_IDSB1','D2_VALFAC','D2_VALFET','D2_BASEFET','
                            D2_CRPRESC','D2_OKISS','D2_09CAT17','D2_16CAT17','D2_ABATINS','D2_ALIQFAB','D2_ALIQFAC','D2_ALIQFET','D2_BASEFAB','D2_BASEFAC','D2_VALFAB','D2_ALIQSOL',
                            'D2_CODLAN','D2_BSSENAR','D2_VLSENAR','D2_ALSENAR','D2_RATEIO','D2_CBASEAF','D2_BASEFUN','D2_ALIQFUN','D2_VALFUN','D2_CODLPRE','D2_ITLPRE','D2_VALPIS',
                            'D2_ALQCOF','D2_ALQCSL','D2_ALQPIS','D2_MARGEM','D2_VLINCMG','D2_PRINCMG','D2_PRODFIN','D2_REVISAO','D2_BSREIN','D2_VREINT','D_E_L_E_T_','R_E_C_N_O_',
                            'R_E_C_D_E_L_','D2_TOTIMP','D2_TOTFED','D2_TOTEST','D2_TOTMUN','D2_IDCFC','D2_VALCPM','D2_BASECPM','D2_ALQCPM','D2_VALFMP','D2_BASEFMP','D2_ALQFMP',
                            'D2_BASEFMD','D2_ALQFMD','D2_VALFMD','D2_BASIMP7','D2_VALIMP7','D2_ALQIMP7','D2_DFABRIC','D2_GRPCST','D2_BASECPB','D2_VALCPB','D2_ALIQCPB','D2_ICMSCOM',
                            'D2_DIFAL','D2_PDORI','D2_PDDES','D2_ALFCCMP','D2_ALIQCMP','D2_BASEDES','D2_VFCPDIF','D2_MFIDELI','D2_FTRICMS','D2_VRDICMS','D2_VALFUND','D2_BASFUND',
                            'D2_ALIFUND','D2_VALIMA','D2_BASIMA','D2_ALIIMA','D2_VALFASE','D2_BASFASE','D2_ALIFASE','D2_INDICE','D2_CSOSN','D2_ALQFECP','D2_VALFECP','D2_VFECPST',
                            'D2_ICMSDIF','D2_VOPDIF','D2_BASEPRO','D2_ALIQPRO','D2_VALPRO','D2_BASFEEF','D2_ALQFEEF','D2_VALFEEF','D2_ALFCPST','D2_SERMAN','D2_MSEXP','D2_HREXPO',
                            'D2_ALMTERC','D2_ITEMGAR','D2_ORCGAR','D2_NRECAGR','D2_SDOC','D2_SDOCREM','D2_SDOCMAN','D2_SDOCORI','D2_TPREPAS','D2_BSFCCMP','D2_FCPAUX','D2_BASFECP',
                            'D2_BSFCPST','D2_CTAREC','D2_DECVLU','D2_PAFMD5','D2_DECQTD','D2_MPLUCRO','D2_MPERCS','D2_MPERCS2','D2_MPERCS3','D2_IDTRIB', ];
    protected $table = 'SD2010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;

    public function nota() {
        return $this->belongsTo(SF2::class, ['D2_FILIAL','D2_DOC','D2_SERIE','D2_CLIENTE','D2_LOJA'],['F2_FILIAL','F2_DOC','F2_SERIE','F2_CLIENTE','F2_LOJA']);
    }

    public function produto() {
        return $this->belongsTo(SB1::class, ['D2_FILIAL','D2_COD'],['B1_FILIAL','B1_COD']);
    }

    public function cliente() {
        return $this->belongsTo(SA1::class, ['D2_CLIENTE','D2_LOJA'],['A1_COD','A1_LOJA']);
    }

    public function scopeVendasMes($query) {
        $query->selectRaw('SUM(D2_VALBRUT) AS VALOR, SUBSTRING(D2_EMISSAO, 1, 6) AS MES');
        $query->groupBy(DB::raw('SUBSTRING(D2_EMISSAO, 1, 6)'));
    }

    public function scopeAgruparClasse($query, $tipo = 'analitico') {
        $query->selectRaw('CAST(SUM(D2_VALBRUT) AS NUMERIC(15,2)) AS VALOR');
        $query->join('SB1010', function($join){
            $join->on('B1_FILIAL', 'D2_FILIAL')->on('B1_COD', 'D2_COD')->on('SB1010.D_E_L_E_T_', '<>', DB::raw("'*'"));
        });
        $query->join('SBM010', function($join){
            $join->on('BM_FILIAL', 'B1_FILIAL')->on('BM_GRUPO', 'B1_GRUPO');
        });

        if ($tipo == 'sintetico') {
            $query->selectRaw("SUBSTRING(BM_DESC, 1, IIF(CHARINDEX('>', BM_DESC) > 0, CHARINDEX('>', BM_DESC)-1, LEN(BM_DESC))) AS DESCRICAO");
            $query->groupBy(DB::raw("SUBSTRING(BM_DESC, 1, IIF(CHARINDEX('>', BM_DESC) > 0, CHARINDEX('>', BM_DESC)-1, LEN(BM_DESC)))"));
        } else {
            $query->selectRaw('BM_DESC AS DESCRICAO');
            $query->groupBy('BM_DESC');
        }
    }
}

