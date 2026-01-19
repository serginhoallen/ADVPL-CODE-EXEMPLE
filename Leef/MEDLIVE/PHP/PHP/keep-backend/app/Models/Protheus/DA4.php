<?php
/**
 * Veiculos
 */
namespace App\Models\Protheus;

class DA4 extends Protheus {
    protected $fillable = [ 'DA4_FILIAL','DA4_COD','DA4_NOME' ];
    protected $table = 'DA4010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;
}


