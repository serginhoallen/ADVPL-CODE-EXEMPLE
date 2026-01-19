<?php
/**
 * Itens de Cotações Bionexo
 */

namespace App\Models\Protheus;

class SZ8 extends Protheus {
    protected $fillable = [ 'Z8_FILIAL','Z8_COD','Z8_SEQ','Z8_CODART','Z8_PRODBIO','Z8_DESCBIO','Z8_UMBIO','Z8_PROD','Z8_DESC','Z8_UM','Z8_QUANT','Z8_PRCUNIT','Z8_MPLUCRO','Z8_TOTAL',
                            'Z8_MARCA','Z8_PRODOBS','D_E_L_E_T_','R_E_C_N_O_','Z8_MPERCS','Z8_MPERCS2','Z8_PRCESP' ];
    protected $table = 'SZ8010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;
}

