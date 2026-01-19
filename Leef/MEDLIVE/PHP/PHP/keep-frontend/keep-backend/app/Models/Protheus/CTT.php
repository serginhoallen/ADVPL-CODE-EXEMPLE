<?php
/**
 * Centros de Custos
 */

namespace App\Models\Protheus;

use DB;

class CTT extends Protheus {
    protected $fillable = [ 'CTT_FILIAL','CTT_CUSTO','CTT_CLASSE','CTT_NORMAL','CTT_DESC01','CTT_BLOQ','CTT_DTEXIS','CTT_CCLP','CTT_CCSUP','CTT_ITOBRG','CTT_CLOBRG',
                            'CTT_ACITEM','CTT_ACCLVL','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_',
                            'CTT_TPLOT','CTT_FPAS','CTT_CODTER','CTT_FAP','CTT_PERRAT','CTT_INTRES','CTT_RESERV','CTT_EMAIL' ];
    protected $table = 'CTT010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;
}


