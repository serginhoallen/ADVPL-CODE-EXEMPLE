<?php

namespace App\Models\Protheus;

class SC9 extends Protheus {
    protected $fillable = [ 'C9_OK','C9_FILIAL','C9_ITEM','C9_PEDIDO','C9_CLIENTE','C9_LOJA','C9_PRODUTO','C9_QTDLIB','C9_DATALIB','C9_SEQUEN','C9_NFISCAL','C9_SERIENF',
                            'C9_GRUPO','C9_IDENTB6','C9_MQTDVOL','C9_MPESBRT','C9_BLCRED','C9_BLOQUEI','C9_PRCVEN','C9_NUMLOTE','C9_NUMSERI','C9_AGREG','C9_ITEMREM',
                            'C9_VENDA','C9_BLEST','C9_LOTECTL','C9_REMITO','C9_DTVALID','C9_RESERVA','C9_QTDRESE','C9_LOCAL','C9_BLWMS','C9_CARGA','C9_CARGATR',
                            'C9_SEQCAR','C9_SEQENT','C9_SERVIC','C9_STSERV','C9_ENDPAD','C9_TPCARGA','C9_PROJPMS','C9_EDTPMS','C9_SERIREM','C9_TASKPMS','C9_QTDLIB2',
                            'C9_LICITA','C9_POTENCI','C9_BLINF','C9_LOTNFC','C9_CODISS','C9_TRT','C9_RETOPER','C9_BLTMS','C9_DAV','C9_REGWMS','C9_DATENT','C9_NUMSEQ',
                            'C9_NUMCP','C9_TPOP','C9_ORDSEP','C9_IDDCF','C9_TIPMEN','C9_TRANSP','C9_MDTCARG','C9_MHRCARG','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_',
                            'C9_TPESTR','C9_FILAGRU','C9_ROMEMB','C9_SOLFLG','C9_SDOCNF','C9_SDOCREM', ];
    protected $table = 'SC9010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;

    public function SC5() {
        return $this->belongsTo(SC5::class, ['C5_FILIAL','C5_NUM'], ['C9_FILIAL','C9_PEDIDO']);
    }
}


