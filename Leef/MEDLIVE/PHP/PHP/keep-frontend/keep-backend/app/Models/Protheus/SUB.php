<?php
/**
 * Itens de Cotações/Orçamentos
 */

namespace App\Models\Protheus;

class SUB extends Protheus {
    protected $fillable = [ 'UB_FILIAL','UB_ITEM','UB_NUM','UB_PRODUTO','UB_SITPROD','UB_QUANT','UB_VRUNIT','UB_VLRITEM','UB_DESC','UB_VALDESC','UB_ACRE','UB_VALACRE','UB_TES','UB_CF',
                            'UB_PRCTAB','UB_BASEICM','UB_LOCAL','UB_UM','UB_EMISSAO','UB_DTENTRE','UB_LOTE','UB_SUBLOTE','UB_DTVALID','UB_NUMPV','UB_ITEMPV','UB_TABELA','UB_OPC',
                            'UB_VLIMPOR','UB_FCICOD','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_','UB_ITEMPC','UB_NUMPCOM','UB_UNSVEN','UB_SEGUM','UB_SERVIC','UB_ENDPAD','UB_MPLUCRO',
                            'UB_MQTDLIB','UB_MITEMBO','UB_UNVENDA','UB_MPERCS','UB_PROMO','UB_MQTDF','UB_MPERCS2','UB_OPER','UB_PICMRET','UB_PRESP','UB_CTRC','UB_PEDINT','UB_STATINT','UB_ERRINT' ];
    protected $table = 'SUB010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;

    public function produto() {
        return $this->belongsTo(SB1::class, ['UB_FILIAL','UB_PRODUTO'], ['B1_FILIAL','B1_COD']);
    }

    public function pedido() {
        return $this->belongsTo(SC5::class, ['UB_FILIAL','UB_NUMPV'],['C5_FILIAL','C5_NUM']);
    }
}

