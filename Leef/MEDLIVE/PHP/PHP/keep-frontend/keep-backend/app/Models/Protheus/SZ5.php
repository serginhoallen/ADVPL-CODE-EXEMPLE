<?php
/**
 * SubClasses de Produto
 */

namespace App\Models\Protheus;

class SZ5 extends Protheus {
    protected $fillable = [ 'Z5_FILIAL','Z5_CODIGO','Z5_DESC','D_E_L_E_T_','R_E_C_N_O_' ];
    protected $table = 'SZ5010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;
}