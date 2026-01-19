<?php
/**
 * Chamados SAC
 */
namespace App\Models\Protheus;

use DB;

class SUC extends Protheus {
    protected $fillable = [ 'UC_FILIAL','UC_CODIGO','UC_DATA','UC_CODCONT','UC_ENTIDAD','UC_CHAVE','UC_OPERADO','UC_MIDIA','UC_OPERACA','UC_STATUS','UC_TIPO','UC_CODCAMP',
                            'UC_PENDENT','UC_HRPEND','UC_CODOBS','UC_INICIO','UC_FIM','UC_CODCANC','UC_DTENCER','UC_CODENCE','UC_CODMOT','UC_DIASDAT','UC_HORADAT','UC_CLIENTE',
                            'UC_LOJA','UC_PROSPEC','UC_CHAORIG','UC_ITCHAOR','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_','UC_CGC','UC_COD','UC_OCORREN','UC_DESOCOR','UC_NF',
                            'UC_NFDEV','UC_CTRC','UC_VALNFO','UC_DTNFO','UC_SETOR','UC_RESPONS','UC_VLFRETE','UC_VLNFD','UC_VEND','UC_MOTPLS','UC_PROTANS','UC_GRUPO',
                            'UC_IDSOL','UC_SOLUCAO','UC_IDSETOR' ];
    protected $table = 'SUC010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;

    public function getStatusDesc() {
        if ($status = @$this->attributes['UC_STATUS']) {
            switch ($status) {
                case '1': return 'Planejado'; break;
                case '2': return 'Pendente'; break;
                case '3': return 'Encerrado'; break;
                default: return 'Não definido'; break;
            }
        } else {
            return '';
        }
    }


    /**
     * Métodos
     */
    public static function devolucoes($vendedor) {
        $sql = "SELECT
            YEAR(SUC.UC_DATA) AS Ano,
            MONTH(SUC.UC_DATA) AS Mes,
            DAY(SUC.UC_DATA) AS Dia,
            CASE WHEN DEV.NF_Fiscal IS NULL THEN 'OCORRENCIA' ELSE 'DEVOLUCAO' END AS Tipo,
            SU9.U9_DESC AS Ocorrencia,
            SUC.UC_CODIGO AS Codigo,
            DEV.ValorContabil,
            SUC.UC_SETOR AS Setor,
            SUC.UC_RESPONS AS Responsavel,
            CASE WHEN SUC.UC_STATUS = '1' THEN 'PLANEJADA'
            ELSE
            CASE WHEN SUC.UC_STATUS = '2' THEN 'PENDENTE'
            ELSE 'ENCERRADA' END END AS Status,
            SUC.UC_NF AS NF_Origem,
            SUC.UC_NFDEV AS NF_Devol,
            DEV.Cliente,
            DEV.Segmento,
            DEV.UF,
            DEV.Observacao,
            DEV.CodVendedorInterno,
            DEV.VendedorInterno,
            DEV.Data AS DataDevol
        FROM SUC010 AS SUC
        LEFT JOIN SU9010 AS SU9 ON
            SUC.UC_OCORREN = SU9.U9_CODIGO
        LEFT JOIN BI_Med_Devolucao_Mensal AS DEV ON
            SUC.UC_NF = DEV.NF_Origem
            AND YEAR(SUC.UC_DATA) = Ano
            AND MONTH(SUC.UC_DATA) = Mes
        WHERE
            SUC.UC_DATA > '20171231'
            AND DEV.NF_Fiscal IS NOT NULL 
            AND ( DEV.CodVendedorInterno = '{$vendedor}' OR DEV.CodVendedorExterno = '{$vendedor}')
        ORDER BY DEV.Data DESC";
        return DB::connection('protheus')->select(DB::raw($sql));
    }
}


