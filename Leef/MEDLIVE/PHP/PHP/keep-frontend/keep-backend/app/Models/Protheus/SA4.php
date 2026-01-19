<?php
/**
 * Tabela de Vendedores
 */

namespace App\Models\Protheus;

class SA4 extends Protheus {
    protected $fillable = [ 'A4_FILIAL','A4_COD','A4_NOME','A4_NREDUZ','A4_VIA','A4_END','A4_MUN','A4_BAIRRO','A4_COD_MUN','A4_EST','A4_CEP','A4_DDI','A4_DDD','A4_TEL','A4_CGC','A4_TELEX','A4_INSEST','A4_EMAIL','A4_HPAGE',
                            'A4_CONTATO','A4_ESTFIS','A4_ENDPAD','A4_LOCAL','A4_RATFRE','A4_COMPLEM','A4_FOMEZER','A4_SUFRAMA','A4_CODPAIS','A4_TPTRANS','A4_COLIG','A4_ENDNOT','A4_IDETIQ','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_',
                            'A4_INSCRM','A4_ECSERVI','A4_ETIQ','A4_ANTT', ];
    protected $table = 'PROTHEUS11_PRODUCAO.dbo.SA4010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;

    public function getCnpjFormatadoAttribute() {
        if (!empty($this->A4_CGC)) {
            $cgc = $this->A4_CGC;
            return substr($cgc, 0, 2) . '.' . substr($cgc, 2, 3) . '.' . substr($cgc, 5, 3) . '/' . substr($cgc, 8, 4) . '-' . substr($cgc, 12, 3);
        }
        return '';
    }
}

