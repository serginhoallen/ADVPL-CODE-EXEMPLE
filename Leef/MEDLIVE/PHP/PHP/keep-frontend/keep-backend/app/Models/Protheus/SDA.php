<?php
/**
 * Endereçamentos
 */

namespace App\Models\Protheus;

class SDA extends Protheus {
    protected $fillable = [ 'DA_FILIAL','DA_PRODUTO','DA_QTDORI','DA_SALDO','DA_DATA','DA_LOTECTL','DA_NUMLOTE','DA_LOCAL','DA_DOC','DA_SERIE','DA_CLIFOR','DA_LOJA','DA_TIPONF','DA_ORIGEM','DA_NUMSEQ','DA_EMPENHO','DA_QTSEGUM','DA_QTDORI2','DA_EMP2','DA_REGWMS','D_E_L_E_T_','R_E_C_N_O_','DA_IDDCF','DA_SDOC' ];
    protected $table = 'SDA010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    protected $filtros = [ 'produto.B1_DESC','fornecedor.A2_NOME' ];
    public $timestamps = false;


    public function fornecedor() {
        return $this->belongsTo(SA2::class, ['DA_CLIFOR','DA_LOJA'], ['A2_COD','A2_LOJA']);
    }

    public function produto() {
        return $this->belongsTo(SB1::class, ['DA_FILIAL','DA_PRODUTO'], ['B1_FILIAL','B1_COD']);
    }
    /**
     * Realiza o bloqueio de estoque via ExecAuto
     * @param array 
     * 'filial','armazem',,'numseq','produto'
     * opcionais: estorno, endereco
     * observacao - opcional
     */
    public static function enderecar(array $dados) {
        try {
            $client = new \SoapClient(config('protheus.webservice.wsdl.enderecar'), config('protheus.webservice.options', []));
            $params = array_change_key_case($dados, CASE_UPPER);
            $retorno = $client->ENDERECAR(['ENDERECAMENTO' => $params]);
            //Analisa resultado
            $resultF = @$retorno->ENDERECARRESULT;
            unset($client);
            return array_change_key_case((array)$resultF, CASE_LOWER);;
        } catch (\Exception $ex) {
            return 'Erro interno do Protheus ao tentar bloquear o lote';
        }
    }
}

