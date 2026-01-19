<?php
/**
 * Tabela de Vendedores
 */

namespace App\Models\Protheus;

class SA3 extends Protheus {
    protected $fillable = [ 'A3_FILIAL','A3_COD','A3_NOME','A3_NREDUZ','A3_END','A3_BAIRRO','A3_MUN','A3_EST','A3_CEP','A3_DDDTEL','A3_TEL','A3_FAX','A3_TELEX','A3_TIPO',
                            'A3_CGC','A3_INSCR','A3_INSCRM','A3_EMAIL','A3_HPAGE','A3_CODUSR','A3_SUPER','A3_GEREN','A3_FORNECE','A3_LOJA','A3_GERASE2','A3_BCO1','A3_REGIAO',
                            'A3_COMIS','A3_ALEMISS','A3_ALBAIXA','A3_ICM','A3_ICMSRET','A3_ISS','A3_IPI','A3_FRETE','A3_ACREFIN','A3_DIA','A3_DDD','A3_PERDESC','A3_TIPSUP',
                            'A3_DIARESE','A3_SENHA','A3_UNIDAD','A3_HAND','A3_PEDINI','A3_QTCONTA','A3_PEDFIM','A3_CLIINI','A3_REGSLA','A3_CLIFIM','A3_CARGO','A3_PROXPED',
                            'A3_PROXCLI','A3_GRPREP','A3_SINCTAF','A3_FAT_RH','A3_SINCAGE','A3_GRUPSAN','A3_SINCCON','A3_DEPEND','A3_PERAGE','A3_PEN_ALI','A3_PERTAF',
                            'A3_TIPVEND','A3_TIMEMIN','A3_NUMRA','A3_URLEXG','A3_USUCORP','A3_PAIS','A3_DDI','A3_HABSINC','A3_CEL','A3_ADMISS','A3_NVLSTR','A3_NIVEL',
                            'A3_LANEXG','A3_PISCOF','A3_LEGADO','A3_CONTRAT','A3_MERCAD','A3_SALARIO','A3_DIARIA','A3_OUTROS','A3_CATEGO','A3_EMACORP','A3_BIAGEND',
                            'A3_BITAREF','A3_BICONT','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_','A3_MATIVO','A3_MMETA','A3_BASEIR','A3_CODISS','A3_MSBLQL','A3_MSEXP',
                            'A3_HREXPO','A3_DTUMOV','A3_HRUMOV','A3_MODTRF','A3_SNAEXG','A3_USERLGI','A3_USERLGA','A3_METAPER' ];
    protected $table = 'SA3010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;
}