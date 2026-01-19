<?php
/**
 * Cotações/Orçamentos
 */

namespace App\Models\Protheus;

use DB;

class SUA extends Protheus {
    protected $fillable = [ 'UA_FILIAL','UA_NUM','UA_CLIENTE','UA_LOJA','UA_CODCONT','UA_DESCNT','UA_OPERADO','UA_CONDPG','UA_TABELA','UA_OPER','UA_MIDIA','UA_VEND','UA_TMK','UA_EMISSAO',
                            'UA_CODCAMP','UA_CODLIG','UA_PROXLIG','UA_HRPEND','UA_CODOBS','UA_VALICM','UA_VALISS','UA_VALIPI','UA_FORMPG','UA_FRETE','UA_DESPESA','UA_COMIS','UA_INICIO',
                            'UA_FIM','UA_CREDITO','UA_STATUS','UA_CANC','UA_CODCANC','UA_ENDCOB','UA_BAIRROC','UA_ENDENT','UA_BAIRROE','UA_CEPC','UA_CEPE','UA_ESTC','UA_ESTE','UA_MUNC',
                            'UA_MUNE','UA_TRANSP','UA_VENDTEF','UA_DATATEF','UA_HORATEF','UA_DOCTEF','UA_AUTORIZ','UA_DOCCANC','UA_DATCANC','UA_HORCANC','UA_INSTITU','UA_NSUTEF',
                            'UA_TIPCART','UA_CARTAO','UA_NUMSL1','UA_NUMSC5','UA_ACRECND','UA_DIASDAT','UA_PROSPEC','UA_HORADAT','UA_EMISNF','UA_VALBRUT','UA_DTLIM','UA_VALMERC',
                            'UA_VLRLIQ','UA_TXDESC','UA_JUROS','UA_ENTRADA','UA_DESCONT','UA_PARCELA','UA_FINANC','UA_ACRESCI','UA_SERIE','UA_DOC','UA_MOEDA','UA_TPCARGA','UA_PDESCAB',
                            'UA_TPFRETE','UA_DOCGER','UA_DESC1','UA_DESC2','UA_DESC3','UA_DESC4','UA_CONTRA','UA_CGCCART','UA_FORCADA','UA_TIPLIB','UA_TIPOCLI','UA_NUMPCOM','UA_MENNOTA',
                            'UA_MENNOT1','UA_NBANCO','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_','UA_NATUREZ','UA_MAGENCI','UA_CONTA','UA_GERAWMS','UA_MAVISO','UA_VEND2','UA_COMIS2',
                            'UA_MAVISOF','UA_MCUSTOP','UA_MVEND','UA_MFIDELI','UA_MSIGLAF','UA_MPEDFID','UA_PROMO','UA_MJUSFRT','UA_MMELTRA','UA_MMELFRT','UA_MSFRETE','UA_MSDIF',
                            'UA_MTPOPER','UA_MTUDOF','UA_MPEDTD','UA_ORCRAP','UA_SDOC','UA_ORIGEM','UA_MORIGEM','UA_MNITECL','UA_MVLCURT','UA_VEICULO','UA_STATINT','UA_ERRINT' ];
    protected $table = 'SUA010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    protected $datesCustom = ['UA_DTLIM','UA_EMISSAO'];
    public $timestamps = false;

    public function itens() {
        return $this->hasMany(SUB::class, ['UB_NUM'],['UA_NUM']);
    }


    public function scopeTotais($query) {
        $query->join('SUB010', function($join) {
            $join->on('UB_FILIAL', 'UA_FILIAL');
            $join->on('UB_NUM', 'UA_NUM');
            $join->on('SUB010.D_E_L_E_T_', '<>', DB::raw("'*'"));
        });
        $query->selectRaw('SUM(SUB010.UB_VLRITEM * SUB010.UB_QUANT) AS VALOR');
        $query->selectRaw("SUM(IIF(SUB010.UB_NUMPV <> '', SUB010.UB_VLRITEM * SUB010.UB_QUANT, 0)) AS VALOR_GANHO");
        $query->selectRaw("(SUM(IIF(SUB010.UB_NUMPV <> '', SUB010.UB_VLRITEM * SUB010.UB_QUANT, 0)) / SUM(SUB010.UB_VLRITEM * SUB010.UB_QUANT)) * 100 AS PERC_GANHO");
    }

    public static function proxCod() {
        $cod = SUA::withoutGlobalScope('semdeletados')->max('UA_NUM');
        $cod++;
        return str_pad($cod, 6, '0', STR_PAD_LEFT);
    }
}