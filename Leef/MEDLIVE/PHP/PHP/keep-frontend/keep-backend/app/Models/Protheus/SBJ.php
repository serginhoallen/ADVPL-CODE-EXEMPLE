<?php
/**
 * Tabela de Vendedores
 */

namespace App\Models\Protheus;

class SBJ extends Protheus {
    protected $fillable = [ 'BJ_FILIAL','BJ_COD','BJ_LOCAL','BJ_DATA','BJ_QINI','BJ_QISEGUM','BJ_LOTECTL','BJ_NUMLOTE','BJ_DTVALID','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_' ];
    protected $table = 'SBJ010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;
}

