<?php
/**
 * Tabela de Vendedores
 */

namespace App\Models\Protheus;

class SB9 extends Protheus {
    protected $fillable = [ 'B9_FILIAL','B9_COD','B9_LOCAL','B9_DATA','B9_QINI','B9_QISEGUM','B9_VINI1','B9_VINI2','B9_VINI3','B9_VINI4','B9_VINI5','B9_VINIFF1','B9_VINIFF2','B9_VINIFF3','B9_VINIFF4','B9_VINIFF5','B9_CUSTD','B9_MCUSTD','B9_CM1','B9_CM2','B9_CM3','B9_CM4','B9_CM5','B9_CMRP1','B9_VINIRP1','B9_CMRP2','B9_VINIRP2','B9_CMRP3','B9_VINIRP3','B9_CMRP4','B9_VINIRP4','B9_CMRP5','B9_VINIRP5','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_' ];
    protected $table = 'SB9010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;
}

