<?php
/**
 * Complemento fiscal do produto
 */

namespace App\Models\Protheus;

class F2Q extends Protheus {
    protected $fillable = [ 'F2Q_FILIAL','F2Q_PRODUT','F2Q_CODANV','F2Q_PMXANV','F2Q_REFANV','F2Q_TIPANV','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_','F2Q_MOTISE','F2Q_RESVSN','F2Q_TPSERV' ];
    protected $table = 'F2Q010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;
}

