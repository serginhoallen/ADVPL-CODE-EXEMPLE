<?php
/**
 * Naturezas de operação
 */

namespace App\Models\Protheus;

use DB;

class SED extends Protheus {
    protected $fillable = [ 'ED_FILIAL','ED_CODIGO','ED_DESCRIC','ED_CALCIRF','ED_CALCISS','ED_PERCIRF','ED_CALCINS','ED_PERCINS','ED_CALCCSL','ED_CALCCOF','ED_CALCPIS',
                            'ED_PERCCSL','ED_PERCCOF','ED_PERCPIS','ED_CONTA','ED_DEDPIS','ED_DEDCOF','ED_BASEINS','ED_CALCSES','ED_BASESES','ED_PERCSES','ED_IRRFCAR',
                            'ED_BASEIRC','ED_INSSCAR','ED_DEBITO','ED_CCD','ED_ITEMD','ED_CLVLDB','ED_CREDIT','ED_CCC','ED_ITEMC','ED_CLVLCR','ED_DEDINSS','ED_BASEIRF',
                            'ED_CALCFET','ED_BASECOF','ED_BASEPIS','ED_APURPIS','ED_APURCOF','ED_PCAPPIS','ED_PCAPCOF','ED_CALCCID','ED_BASECID','ED_PERCCID','ED_TIPO',
                            'ED_PAI','ED_USO','ED_GRPNAT','ED_RATOBR','ED_MSBLQL','ED_COND','ED_REDPIS','ED_REDCOF','ED_TABCCZ','ED_CODCCZ','ED_GRUCCZ','ED_CSTPIS',
                            'ED_CLASFIS','ED_INDCMLT','ED_INDRET','ED_CSTCOF','ED_DTINCLU','ED_MOVBCO','ED_DTFCCZ','ED_MSEXP','ED_TPREG','ED_JURCAP','ED_RINSSPA',
                            'ED_CDRECSL','ED_PERCIOF','ED_RECDAC','ED_ESCRIT','ED_GRPJUR','ED_IDHIST','ED_CALCFMP','ED_PERQFMP','ED_CDRECA','ED_NATDC','ED_NATMT',
                            'ED_NATJR','ED_CDDEDA','ED_RECFUN','ED_RECIRRF','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_','ED_CALCINP','ED_PERCINP','ED_PCCINDV','ED_ALUGUEL',
                            'ED_CODRET','ED_F100','ED_JURSPD','ED_TPAPOS','ED_PERAPOS','ED_CMOEJUR','ED_TPCOJR','ED_CFJUR','ED_CPJUR','ED_CRJUR','ED_BANCJUR','ED_CBANCO',
                            'ED_CAGENC','ED_CCONTA','ED_CCJURI','ED_RATJUR','ED_CPRB' ];
    protected $table = 'SED010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;
}


