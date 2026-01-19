<?php
/**
 * Compradores
 */

namespace App\Models\Protheus;

class SY1 extends Protheus {
    protected $fillable = [ 'Y1_FILIAL','Y1_COD','Y1_NOME','Y1_USER','Y1_TEL','Y1_FAX','Y1_EMAIL','Y1_GRAPROV','Y1_PEDIDO','Y1_GRUPCOM','Y1_GRAPRCP','Y1_ACCID','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_' ];
    protected $table = 'SY1010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;
}

