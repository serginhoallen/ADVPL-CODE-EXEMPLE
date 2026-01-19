<?php
/**
 * CEST
 */

namespace App\Models\Protheus;

use DB;

class F0G extends Protheus {
    protected $fillable = [ 'F0G_FILIAL','F0G_CEST','F0G_DESCRI','F0G_DESCR2','F0G_CONV','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_' ];
    protected $table = 'F0G010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;
}