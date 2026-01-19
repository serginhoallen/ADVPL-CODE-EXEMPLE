<?php
/**
 * Unidades de Medida
 */

namespace App\Models\Protheus;

class SAH extends Protheus {
    protected $fillable = [ 'AH_FILIAL','AH_UNIMED','AH_UMRES','AH_DESCPO','AH_DESCIN','AH_DESCES','AH_COD_SIS','AH_SIS_MER','AH_UM_SRF','AH_CODRIEX','AH_COD_CO','AH_UMFCI','AH_CODERP','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_' ];
    protected $table = 'SAH010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;
}

