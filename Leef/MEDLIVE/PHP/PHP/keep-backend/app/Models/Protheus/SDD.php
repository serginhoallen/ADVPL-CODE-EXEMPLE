<?php
/**
 * Bloqueios d eLote
 */

namespace App\Models\Protheus;

class SDD extends Protheus {
    protected $fillable = [ 'DD_FILIAL','DD_DOC','DD_PRODUTO','DD_LOCAL','DD_LOTECTL','DD_NUMLOTE','DD_DTVALID','DD_LOCALIZ','DD_NUMSERI','DD_QUANT','DD_SALDO','DD_QTDORIG','DD_MOTIVO','DD_OBSERVA',
                            'DD_QTSEGUM','DD_SALDO2','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_','DD_IDSDD' ];
    protected $table = 'SDD010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;


    public function produto() {
        return $this->belongsTo(SB1::class, ['DD_FILIAL','DD_PRODUTO'],['B1_FILIAL','B1_COD']);
    }

    /**
     * Realiza o bloqueio de estoque via ExecAuto
     * @param array 
     * 'filial',,'local','lote','motivo','produto','quantidade'
     * observacao - opcional
     */
    public static function bloquearEstoque(array $dados) {
        try {
            $client = new \SoapClient(config('protheus.webservice.wsdl.blq_estoque'), config('protheus.webservice.options', []));
            $params = array_change_key_case($dados, CASE_UPPER);
            $retorno = $client->BLOQUEAR(['BLOQUEIO' => $params]);
            //Analisa resultado
            $resultF = @$retorno->BLOQUEARRESULT;
            unset($client);
            return array_change_key_case((array)$resultF, CASE_LOWER);;
        } catch (\Exception $ex) {
            return 'Erro interno do Protheus ao tentar bloquear o lote';
        }
    }

    /**
     * Realiza o bloqueio de estoque via ExecAuto
     * @param array 
     * 'filial',,'doc'
     */
    public static function liberarEstoque(array $dados) {
        try {
            $client = new \SoapClient(config('protheus.webservice.wsdl.lib_estoque'), config('protheus.webservice.options', []));
            $params = array_change_key_case($dados, CASE_UPPER);
            $retorno = $client->LIBERAR(['LIBERACAO' => $params]);
            //Analisa resultado
            $resultF = @$retorno->LIBERARRESULT;
            unset($client);
            return array_change_key_case((array)$resultF, CASE_LOWER);;
        } catch (\Exception $ex) {
            return 'Erro interno do Protheus ao tentar bloquear o lote';
        }
    }
}




