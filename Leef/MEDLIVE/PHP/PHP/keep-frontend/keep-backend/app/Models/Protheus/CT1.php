<?php
/**
 * Contas
 */

namespace App\Models\Protheus;

use DB;

class CT1 extends Protheus {
    protected $fillable = [ 'CT1_FILIAL','CT1_CONTA','CT1_DESC01','CT1_DESC02','CT1_DESC03','CT1_DESC04','CT1_DESC05','CT1_CLASSE','CT1_NORMAL','CT1_RES','CT1_BLOQ',
                            'CT1_DTBLIN','CT1_DTBLFI','CT1_DC','CT1_NCUSTO','CT1_CC','CT1_CVD02','CT1_CVD03','CT1_CVD04','CT1_CVD05','CT1_CVC02','CT1_CVC03','CT1_CVC04',
                            'CT1_CVC05','CT1_CTASUP','CT1_HP','CT1_ACITEM','CT1_ACCUST','CT1_ACCLVL','CT1_DTEXIS','CT1_DTEXSF','CT1_CTAVM','CT1_CTARED','CT1_CTALP',
                            'CT1_CTAPON','CT1_BOOK','CT1_GRUPO','CT1_AGLSLD','CT1_RGNV1','CT1_RGNV2','CT1_RGNV3','CT1_CCOBRG','CT1_ITOBRG','CT1_CLOBRG','CT1_TRNSEF',
                            'CT1_AGLUT','CT1_LALUR','CT1_CTLALU','CT1_TPLALU','CT1_LALHIR','CT1_RATEIO','CT1_ESTOUR','CT1_CODIMP','CT1_AJ_INF','CT1_NATCTA','CT1_ACATIV',
                            'CT1_ATOBRG','CT1_ACET05','CT1_05OBRG','CT1_INDNAT','CT1_SPEDST','CT1_NTSPED','CT1_ACAT01','CT1_AT01OB','CT1_ACAT02','CT1_AT02OB','CT1_ACAT03',
                            'CT1_AT03OB','CT1_ACAT04','CT1_AT04OB','CT1_TPO01','CT1_TPO02','CT1_TPO03','CT1_TPO04','CT1_INTP','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_',
                            'CT1_PVARC','CT1_CVD01','CT1_CVC01','CT1_MOEDVM','CT1_DIOPS' ];
    protected $table = 'CT1010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;
}


