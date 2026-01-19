<?php
/**
 * Tabela Anvisa do CallCenter Novo
 */
namespace App\Models\Protheus;

class Z07 extends Protheus {
    protected $fillable = [ 'Z07_FILIAL','Z07_PATIV','Z07_CNPJ','Z07_LABOR','Z07_GGREM','Z07_REGIST','Z07_EAN1','Z07_EAN2','Z07_EAN3','Z07_PRODUT',
                            'Z07_APRES','Z07_CLASSE','Z07_TIPO','Z07_PFSIMP','Z07_PF00','Z07_PF12','Z07_PF17','Z07_PF17A','Z07_PF175','Z07_PF175A',
                            'Z07_PF18','Z07_PF18A','Z07_PF20','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_','Z07_PGSIMP','Z07_PG00','Z07_PG12','Z07_PG17',
                            'Z07_PG17A','Z07_PG175','Z07_PG175A','Z07_PG18','Z07_PG18A','Z07_PG20','Z07_PGCAP','Z07_CONFAZ','Z07_ICMS0','Z07_ORIGEM' ];
    protected $table = 'Z07010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;
}