<?php
/**
 * XMLs de NF
 * 
 * */

namespace App\Models\Protheus;

use NFePHP\DA\NFe\Danfe;

class SPED054 extends Protheus {
    protected $fillable = [ 'ID_ENT','LOTE','NFE_ID','NFE_CHV','CSTAT_SEFR','XMOT_SEFR','DTREC_SEFR','HRREC_SEFR','NFE_PROT','XML_PROT',
                            'DTVER_LOTP','HRVER_LOTP','TSMJOBEXP','TOTVSCOLAB','NUMDOCNEOG','STATDOCNEO','D_E_L_E_T_','R_E_C_N_O_',
                            'R_E_C_D_E_L_','LOGID', ];
    protected $table = 'SPED054';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;
}

