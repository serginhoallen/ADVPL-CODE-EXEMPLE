<?php
/**
 * Movimentação Interna
 */

namespace App\Models\Protheus;

use Illuminate\Support\Facades\Http;

class SD3 extends Protheus {
    protected $fillable = [ 'D3_FILIAL','D3_TM','D3_COD','D3_UM','D3_QUANT','D3_CF','D3_CONTA','D3_OP','D3_LOCAL','D3_DOC','D3_EMISSAO','D3_GRUPO','D3_CUSTO1','D3_CUSTO2','D3_CUSTO3','D3_CUSTO4','D3_CUSTO5','D3_CC','D3_PARCTOT',
                            'D3_ESTORNO','D3_NUMSEQ','D3_SEGUM','D3_QTSEGUM','D3_TIPO','D3_NIVEL','D3_USUARIO','D3_REGWMS','D3_PERDA','D3_DTLANC','D3_TRT','D3_CHAVE','D3_IDENT','D3_SEQCALC','D3_RATEIO','D3_LOTECTL','D3_NUMLOTE',
                            'D3_DTVALID','D3_LOCALIZ','D3_NUMSERI','D3_CUSFF1','D3_CUSFF2','D3_CUSFF3','D3_CUSFF4','D3_CUSFF5','D3_ITEM','D3_OK','D3_ITEMCTA','D3_CLVL','D3_PROJPMS','D3_TASKPMS','D3_ORDEM','D3_SERVIC','D3_STSERV',
                            'D3_OSTEC','D3_POTENCI','D3_REGATEN','D3_ITEMSWN','D3_DOCSWN','D3_ITEMGRD','D3_STATUS','D3_CUSRP1','D3_CUSRP2','D3_CUSRP3','D3_CUSRP4','D3_CUSRP5','D3_CMRP','D3_MOEDRP','D3_REVISAO','D3_MOEDA',
                            'D3_CMFIXO','D3_PMACNUT','D3_PMICNUT','D3_EMPOP','D3_GARANTI','D3_DIACTB','D3_NODIA','D3_NRBPIMS','D3_QTGANHO','D3_QTMAIOR','D3_CHAVEF1','D3_CODLAN','D3_OKISS','D3_PERIMP','D3_VLRVI','D3_VLRPD',
                            'D_E_L_E_T_','R_E_C_N_O_','D3_MHIST','D3_TPESTR','D3_TANQUE','D3_MASSA','D3_TEMPAMO','D3_TEMPTAQ','D3_DENSAMB','D3_QTDAMB','D3_FATCORR','D3_TPMOVAJ','D3_CODFOR','D3_LOJAFOR','D3_NFORP','D3_OBS',
                            'D3_CHAVEF2','D3_HAWB','D3_IDDCF','D3_NUMSA','D3_NRABATE','D3_ITEMSA','D3_TEATF','D3_OBSERVA','D3_CODSAF','D3_PERBLK','D3_FORNDOC','D3_LOJADOC','D3_FATHER' ];
    protected $table = 'SD3010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;

    public static function ajustaEstoque($dados) {
        $sb1 = SB1::where(['B1_FILIAL' => '0101', 'B1_COD' => $dados['codigo']])->first(['B1_FILIAL','B1_COD','R_E_C_N_O_','B1_RASTRO','B1_LOCALIZ']);
        if ($sb1) {
            $itens1 = [];
            $itens2 = [];
            $sequencia = null;
            //Monta lista de movimentos
            if ($dados['operacao'] == 'S') {
                foreach($dados['movimentos'] as $mov) {
                    array_push($itens1, [
                        'PRODUTO' => $dados['codigo'],
                        'QUANTIDADE' => intval($mov['quantidade']),
                        'ARMAZEM' => $mov['armazem'],
                        'LOTE' => '',
                        'ENDERECO' => ''
                    ]);
                    array_push($itens2, [
                        'PRODUTO' => $dados['codigo'],
                        'QUANTIDADE' => intval($mov['quantidade']),
                        'ARMAZEM' => $mov['armazem'],
                        'LOTE' => $mov['lote'],
                        'ENDERECO' => 'WMS-SPARK'
                    ]);
                }
            } else if ($dados['operacao'] == 'E') {
                foreach($dados['movimentos'] as $mov) {
                    array_push($itens1, [
                        'PRODUTO' => $dados['codigo'],
                        'QUANTIDADE' => intval($mov['quantidade']),
                        'ARMAZEM' => $mov['armazem'],
                        'LOTE' => $mov['lote'],
                        'ENDERECO' => 'WMS-SPARK'
                    ]);
                    array_push($itens2, [
                        'PRODUTO' => $dados['codigo'],
                        'QUANTIDADE' => intval($mov['quantidade']),
                        'ARMAZEM' => $mov['armazem'],
                        'LOTE' => '',
                        'ENDERECO' => ''
                    ]); 
                }
            }
            //Executa o  procedimento
            $body = [];
            $body['FILIAL'] = '0101';
            $body['CC'] = '';
            $body['TIPOMOV'] = '401';
            $body['DOC'] = 'CORRER';
            if ($dados['operacao'] == 'S') {
                $sb1->update(['B1_RASTRO' => 'N', 'B1_LOCALIZ' => 'N']);
            }
            //Faz o primeiro moviento interno
            $body['ITENS'] = $itens1;
            $response = Http::post(config('protheus.webservice.rest.mov_multipla'), $body)->json();
            if (@$response['errorCode'] !== '0') {
                return ['erro' => true, 'mensagem' => @$response['errorMessage'] ];
            }
            //Atualiza a B1 de acordo com a Operação
            if ($dados['operacao'] == 'E') {
                $sequencia = $response['sequencial'];
                $sb1->update(['B1_RASTRO' => 'N', 'B1_LOCALIZ' => 'N']);
            } else if ($dados['operacao'] == 'S') {
                $sb1->update(['B1_RASTRO' => 'L', 'B1_LOCALIZ' => 'S']);
            }
            //Faz a segunda requisicao
            $body['TIPOMOV'] = '501';
            $body['ITENS'] = $itens2;
            $response = Http::post(config('protheus.webservice.rest.mov_multipla'), $body)->json();
            if (@$response['errorCode'] !== '0') {
                return ['erro' => true, 'mensagem' => @$response['errorMessage'] ];
            }
            //Atualiza a B1 de acordo com a Operação
            if ($dados['operacao'] == 'E') {
                $sb1->update(['B1_RASTRO' => 'L', 'B1_LOCALIZ' => 'S']);
            }
            //
            //Faz Endereçamento automatico caso seja uma Entrada
            if ($dados['operacao'] == 'E' && $sequencia) {
                $response = Http::post(config('protheus.webservice.rest.enderecar'), [
                    'FILIAL' => '0101',
                    'SEQUENCIA' => $sequencia,
                    'ARMAZEM' => '01',
                    'PRODUTO' => $dados['codigo']
                ])->json();
                if (@$response['errorCode'] !== '0') {
                    return ['erro' => true, 'mensagem' => 'Falha ao endereçar, necessário endereçar manualmente' ];
                }
            }
            return ['erro' => false, 'mensagem' => 'Operação realizada com sucesso!'];
        } else {
            return ['erro' => true, 'mensagem' => 'Produto não encontrado!'];
        }
    }
}




