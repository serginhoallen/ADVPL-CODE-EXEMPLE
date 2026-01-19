<?php
/**
 * Cliente/Fornecedor X Contratos
 */
namespace App\Models\Protheus;

class CNC extends Protheus {
    protected $fillable = [ 'CNC_FILIAL','CNC_NUMERO','CNC_CODIGO','CNC_LOJA','CNC_CODED','CNC_NUMPR','CNC_REVISA','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_','CNC_CLIENT','CNC_LOJACL' ];
    protected $table = 'CNC010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;

    public function cliente() {
        return $this->belongsTo(SA1::class, ['CNC_CLIENT','CNC_LOJACL'], ['A1_COD','A1_LOJA']);
    }
}


