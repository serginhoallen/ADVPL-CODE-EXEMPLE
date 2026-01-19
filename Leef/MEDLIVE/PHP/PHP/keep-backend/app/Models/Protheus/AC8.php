<?php
/**
 * Contatos do Cliente
 */

namespace App\Models\Protheus;

class AC8 extends Protheus {
    protected $fillable = [ 'AC8_FILIAL','AC8_FILENT','AC8_ENTIDA','AC8_CODENT','AC8_CODCON','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_' ];
    protected $table = 'AC8010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;
}