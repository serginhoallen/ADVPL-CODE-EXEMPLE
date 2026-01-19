<?php
/**
 * Classes de Produto
 */

namespace App\Models\Protheus;

class SZ4 extends Protheus {
    protected $fillable = [ 'Z4_FILIAL','Z4_CODIGO','Z4_DESC','D_E_L_E_T_','R_E_C_N_O_','Z4_MPCUSOP' ];
    protected $table = 'SZ4010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;
}

