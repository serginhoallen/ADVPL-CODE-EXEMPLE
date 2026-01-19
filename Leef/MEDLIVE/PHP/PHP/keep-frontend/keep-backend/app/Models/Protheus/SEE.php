<?php
/**
 * Contas bancárias
 */

namespace App\Models\Protheus;

class SEE extends Protheus {
    protected $fillable = [ 'EE_FILIAL','EE_CODIGO','EE_AGENCIA','EE_DVAGE','EE_CONTA','EE_DVCTA','EE_SUBCTA','EE_ULTDSK','EE_NUMBCO','EE_DC','EE_NUMAUT','EE_CEPDEP','EE_OPER','EE_IOF','EE_INSTPRI','EE_INSTSEC',
                            'EE_EXTEN','EE_FAXINI','EE_FAXFIM','EE_FAXATU','EE_CODEMP','EE_TABELA','EE_DESPCRD','EE_LOTE','EE_NRBYTES','EE_TIPODAT','EE_LOTECP','EE_BYTESXT','EE_COBELET','EE_CODCOBE','EE_FIMLIN',
                            'EE_RETAUT','EE_AGLCTB','EE_ATUMOE','EE_DIRPAG','EE_DIRREC','EE_CFGPAG','EE_CFGREC','EE_BKPPAG','EE_BKPREC','EE_DESCOM','EE_CNABPG','EE_CNABRC','EE_PROCFL','EE_MULTNT','EE_CTBTRF',
                            'EE_RETBCO','EE_FORMEN1','EE_FORMEN2','EE_FOREXT1','EE_FOREXT2','EE_DIASPRT','EE_CODCART','EE_TPCOBRA','EE_TIPCART','EE_NUMCTR','EE_TAMOCOR','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_',
                            'EE_VARCART','EE_FIDENTI','EE_POSCONV','EE_NUMCONV','EE_DTVALID','EE_CODOFI','EE_AGEOFI','EE_DVAGOFI','EE_CTAOFI','EE_DVCTOFI','EE_PERMPG' ];
    protected $table = 'SEE010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;
}

