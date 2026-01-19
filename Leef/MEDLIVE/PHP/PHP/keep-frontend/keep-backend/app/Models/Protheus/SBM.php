<?php
/**
 * Tabela de Grupos de produtos
 */
namespace App\Models\Protheus;

class SBM extends Protheus {
    protected $fillable = [ 'BM_FILIAL','BM_GRUPO','BM_DESC','BM_PICPAD','BM_PROORI','BM_CODMAR','BM_STATUS','BM_GRUREL','BM_TIPGRU',
                            'BM_MARKUP','BM_PRECO','BM_LENREL','BM_TIPMOV','BM_CLASGRU','BM_FORMUL','D_E_L_E_T_','R_E_C_N_O_',
                            'R_E_C_D_E_L_','BM_MARGPRE','BM_CODGRT','BM_TPSEGP','BM_DTUMOV','BM_HRUMOV','BM_CONC','BM_CORP',
                            'BM_EVENTO','BM_LAZER' ];
    protected $table = 'SBM010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;
}