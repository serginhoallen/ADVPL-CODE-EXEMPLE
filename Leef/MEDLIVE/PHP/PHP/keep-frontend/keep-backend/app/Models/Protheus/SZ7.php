<?php
/**
 * Cabeçalho de Cotações Bionexo
 */

namespace App\Models\Protheus;

class SZ7 extends Protheus {
    protected $fillable = [ 'Z7_FILIAL','Z7_STATUS','Z7_DTVENC','Z7_HRVENC','Z7_COD','Z7_CODBION','Z7_DESBION','Z7_TPCLIEN','Z7_CLIENTE','Z7_LOJA','Z7_HOSPNOM','Z7_UFCLI','Z7_HOSCNPJ',
                            'Z7_CONTATO','Z7_CODPAG','Z7_DESCPAG','Z7_COND','Z7_VALIDAD','Z7_DTALTER','Z7_HRALTER','Z7_IMPORT','Z7_UPLOAD','Z7_FRETE','Z7_FATMIN','Z7_USUARIO','Z7_OBSBIO',
                            'Z7_OBS','Z7_TERMO','Z7_ULTERR','Z7_DTERR','Z7_VEND1','D_E_L_E_T_','R_E_C_N_O_','Z7_FAKE','Z7_VINC','Z7_PRZENTR','Z7_PROMO','Z7_MNEGOC','Z7_TIMBRE' ];
    protected $table = 'SZ7010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;

    public function itens() {
        return $this->hasMany(SZ8::class, ['Z8_COD'], ['Z7_COD']);
    }
}

