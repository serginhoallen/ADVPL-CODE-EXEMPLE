<?php
/**
 * Preços ANVISA
 */

namespace App\Models\Protheus;

class SZA extends Protheus {
    protected $fillable = [ 'ZA_FILIAL','ZA_EAN','ZA_PERCENT','ZA_VALOR','ZA_ZFRANCA','D_E_L_E_T_','R_E_C_N_O_','ZA_VALPF','ZA_ORIGEM' ];
    protected $table = 'SZA010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;
}

