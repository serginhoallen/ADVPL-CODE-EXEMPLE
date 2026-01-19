<?php
/**
 * Tabelas genéricas
 */

namespace App\Models\Protheus;

class SX5 extends Protheus {
    protected $fillable = [ 'X5_FILIAL','X5_TABELA','X5_CHAVE','X5_DESCRI','X5_DESCSPA','X5_DESCENG','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_' ];
    protected $table = 'SX5010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;
}

