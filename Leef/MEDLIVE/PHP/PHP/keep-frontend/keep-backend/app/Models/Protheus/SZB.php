<?php
/**
 * Documentos
 */

namespace App\Models\Protheus;

class SZB extends Protheus {
    protected $fillable = [ 'ZB_FILIAL','ZB_TIPOCF','ZB_CODIGO','ZB_LOJA','ZB_NREDUZ','ZB_UF','ZB_CGC','ZB_TIPO','ZB_DTVALID','D_E_L_E_T_','R_E_C_N_O_' ];
    protected $table = 'SZB010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;

    public function tipoDocumento() {
        return $this->belongsTo(SZC::class, ['ZB_FILIAL','ZB_TIPO'], ['ZC_FILIAL','ZC_CODIGO']);
    }
}

