<?php
/**
 * Tipos de Documento
 */

namespace App\Models\Protheus;

class SZC extends Protheus {
    protected $fillable = [ 'ZC_FILIAL','ZC_CODIGO','ZC_DESCRI','ZC_CLIFOR','ZC_OBRIGAT','ZC_SEGMENT','D_E_L_E_T_','R_E_C_N_O_','ZC_SEG1','ZC_SEG2','ZC_SEG3','ZC_SEG4','ZC_SEG5' ];
    protected $table = 'SZC010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;
}

