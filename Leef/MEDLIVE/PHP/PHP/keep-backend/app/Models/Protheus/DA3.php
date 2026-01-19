<?php
/**
 * Veiculos
 */
namespace App\Models\Protheus;

class DA3 extends Protheus {
    protected $fillable = [ 'DA3_FILIAL','DA3_COD','DA3_DESC','DA3_PLACA' ];
    protected $table = 'DA3010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;
}


