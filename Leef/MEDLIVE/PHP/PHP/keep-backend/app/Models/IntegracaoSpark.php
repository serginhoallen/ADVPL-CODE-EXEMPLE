<?php

namespace App\Models;

use DB;
use Illuminate\Database\Eloquent\Model;
use Mail;
use Illuminate\Support\Facades\Log;
use Cache;

use App\Models\Protheus\SA1;
use App\Models\Protheus\SB1;
use App\Models\Protheus\SC6;
use App\Models\Protheus\SC5;
use App\Models\Protheus\SA2;
use App\Models\Spark\CustomerOrder;
use App\Models\Protheus\SC9;
use App\Mail\PedidoIncompletoMail;
use App\Models\Usuario;
use App\Models\Parametro;

class IntegracaoSpark extends Model {
    protected $fillable = ['filial','pedido','cliente','loja','item','sequencia','produto','quantidade','lote','ordem','operacao','prioridade','mensagem','datahora','idusuario','recno_sc6','recno_sc5','lote_protheus','validade_curta'];
    protected $table = 'integracao_spark';
    public $timestamps = false;

    /**
     * Função que cria as ordens de separação na SPARK via WebService SOAP
     * @param $pedido: Numero do pedido
     * @param $itens: Array de Objetos do tipo IntegracaoSpark
     * @param $prioridade: prioridade da ordem
     * @param $ordem: Número da Ordem
     * @param $destino: $destino padrao do cadastro da transportadora
     * @param $carga: COD - NREDUZ da transportadora caso esteja indicada no pedido
     */
    public static function orderSt(string $pedido, array $itens, int $prioridade, string $ordem, $destino = '', $carga = '', $comment = '') {
        $wsdl = config('spark.url') . config('spark.funcoes.orderSt');
        $client =  new \SoapClient($wsdl, config('spark.options'));
        $body = [
            'username' => config('spark.usuario'),
            'password' => config('spark.senha'),
            'clientRef' => config('spark.cli'),
            'orderRef' => $ordem,
            'documentUrl' => null,
            'labelUrl' => null,
            'destination' => $destino,
            'orderStrategyName' => 'Padrao',
            'deliveryDate' => date('Y-m-d'),
            'prio' => $prioridade,
            'startPicking' => false,
            'completeOnly' => false,
            'comment' => $comment,
            'separatedByCluster' => false,
            'isVAS' => false,
            'shipment' => $carga,
            'orderID' => $pedido
        ];
        $body['positions'] = [];
        foreach ($itens as $item) {
            $auxItem = [
                'clientRef' => config('spark.cli'),
                'batchRef' => $item->lote,
                'articleRef' => $item->produto,
                'additionalContent' => $item->pedido . $item->item . $item->sequencia . $item->produto,
                'amount' => $item->quantidade,
                'madeToOrder' => null,
                'minimumResidualDays' => $item->validade_curta
            ];
            array_push($body['positions'], $auxItem);
        }
        try {
            $retorno = $client->orderSt($body);
            if (@$retorno->return) {
                return ['erro' => false, 'mensagem' => ''];
            } else {
                return ['erro' => true, 'mensagem' => $retorno->getMessage() ?? 'Ordem não incluída'];;
            }
        } catch (\Exception $ex) {
            return ['erro' => true, 'mensagem' => $ex->getMessage()];
        }
    }


    /**
     * Função que valida as C9s do pedido com a base da Spark
     * @param $itens: Array de Objetos do tipo IntegracaoSpark
     */
    public static function validaSpark(array $itens) {
        $naoexiste = [];
        $existe = [];
        if (count($itens) == 0) {
            return [
                'naoexiste' => $naoexiste,
                'existe' => $existe
            ];
        }
        //Pega o numero do pedido e verifica se existe ordem na Spark
        $pedido = $itens[0]->pedido;
        $customorder = CustomerOrder::where('entity_lock', 0)->wherePedido($pedido)->where('state', '<>', 800)->get();
        //Busca cliente/forncecedor para validação publico/privado
        $cliente = SA1::where(['A1_FILIAL' => '01', 'A1_COD' => $itens[0]->cliente, 'A1_LOJA' => $itens[0]->loja])->first();
        //Busca Fornecedor (Devoluções de compra)
        $fornecedor = SA2::where(['A2_FILIAL' => '01', 'A2_COD' => $itens[0]->cliente, 'A2_LOJA' => $itens[0]->loja])->first();
        //Se não tem pedido na SPARK libera todos
        if ($customorder->count() == 0) {
            $naoexiste = $itens;
        //Se o cliente for publico não realiza validações
        } else if (($cliente && @$cliente->A1_SATIV1 == '000001') || (!$cliente && $fornecedor)) {
            $naoexiste = $itens;
        } else {
            $itens_spark = collect();
            //Se houver mais de uma ordem na spark para o mesmo pedido junta todos os itens em uma colection
            foreach($customorder as $order) {
                foreach($order->itens as $x) {
                    $itens_spark->push([
                        'produto' => $x->produto->item_nr,
                        'lote' => @$x->lote ? $x->lote->name : '',
                        'ordem' => $order->externalnumber
                    ]);
                }
            }
            //Valida item a item d C9 com a Spark
            foreach ($itens as $item) {
                $item_spk = $itens_spark->filter(function ($value) use($item) {
                    if (!empty($item->lote)) {
                        return $item->produto == $value['produto'] && $item->lote == $value['lote'];
                    }
                    return $item->produto == $value['produto'];
                });
                if ($item_spk->count() == 0) {
                    array_push($naoexiste, $item);
                } else {
                    $item->ordem = substr($item_spk->first()['ordem'], 4, 6);
                    array_push($existe, $item);
                }
            }
        }
        return [
            'naoexiste' => $naoexiste,
            'existe' => $existe
        ];
    }

    /**
     * Gerar numero de ordem
     */
    public static function geraNumOrdem($filial, $pedido) {
        $proxordem = Cache::get('prox_ordem', null);
        if (!$proxordem) {
            $proxordem = IntegracaoSpark::max('ordem');
            if (!$proxordem) {
                $proxordem = 'B00000';
            }
        }
        $proxordem++;
        Cache::put('prox_ordem', $proxordem);
        return $filial . $proxordem . '-' . $pedido;
    }

    /**
     * Recebe o RECNO de uma C6 e seta as C9s correspondentes como enviadas ao SPARK
     * @param $recnoSC6: RECNO da C6 em questão
     * @param $ordem: Ordem de Separação
     */
    public static function setaStatusC9($recnoC6, $ordem) {
        if ($sc6 = SC6::find($recnoC6)) {
            $sc9 = $sc6->SC9->filter(function($d) {
                return $d->C9_BLEST == '' && $d->C9_BLCRED == '' && $d->C9_BLWMS == '' && $d->C9_NFISCAL == '';
            });
            foreach($sc9 as $bloq) {
                $bloq->update([
                    'C9_BLWMS' => '03',
                    'C9_ORDSEP' => $ordem
                ]);
            }
        }
    }

    /**
     * Função responsável pela montagem da tag Comment do método OrderSt
     * @param $recno_sc5: RECNO do pedido
     */
    public static function montaComment($recno_sc5) {
        $dados = [];
        if ($sc5 = SC5::find($recno_sc5)) {
            @$sc5->transportadora ? array_push($dados, 'TRANSP:' . tirarAcentos($sc5->transportadora->A4_NREDUZ)) : null;
            //se pedido de devolucao
            if (in_array($sc5->C5_TIPO, ['D','B'])) {
                if ( $sa2 = SA2::where(['A2_COD' => $sc5->C5_CLIENTE, 'A2_LOJA' => $sc5->C5_LOJACLI])->first() ) {
                    array_push($dados, 'CONSUMIDOR:' . tirarAcentos($sa2->A2_NOME));
                    array_push($dados, 'END:' . tirarAcentos($sa2->A2_END . ' ' . $sa2->A2_COMPLEM . '-' . $sa2->A2_BAIRRO));
                    array_push($dados, 'CID:' . tirarAcentos($sa2->A2_MUN . '-' . $sa2->A2_EST));
                    array_push($dados, 'CEP:' . tirarAcentos($sa2->A2_CEP));
                    array_push($dados, 'Destino: ' . tirarAcentos($sc5->C5_CLIENTE . '-' . $sa2->A2_NOME . ' | ' . $sa2->A2_MUN . '-' . $sa2->A2_EST) . PHP_EOL . 'Aviso: ' . tirarAcentos($sc5->C5_MAVISO));
                }
            } else {
                if (@$sc5->SA1) {
                    array_push($dados, 'CONSUMIDOR:' . tirarAcentos($sc5->SA1->A1_NREDUZ));
                    array_push($dados, 'END:' . tirarAcentos($sc5->SA1->A1_END . ' ' . $sc5->SA1->A1_COMPLEM . '-' . $sc5->SA1->A1_BAIRRO));
                    array_push($dados, 'CID:' . tirarAcentos($sc5->SA1->A1_MUN . '-' . $sc5->SA1->A1_EST));
                    array_push($dados, 'CEP:' . tirarAcentos($sc5->SA1->A1_CEP));
                    array_push($dados, 'Destino: ' . tirarAcentos( $sc5->C5_CLIENTE . '-' . $sc5->SA1->A1_NOME . ' | ' . $sc5->SA1->A1_MUN . '-' . $sc5->SA1->A1_EST ) . PHP_EOL . 'Aviso: ' . tirarAcentos($sc5->C5_MAVISO));
                }
            }
            array_push($dados, '');
        }
        return implode(';', $dados);
    }

    /**
     * Função que recebe uma ordem como parÂmetro e realiza o cancelamento da mesma no Protheus(C9) e tabela de retornos
     * @param ordem: filial(4)ordem(6)-pedido(6) - Padrão Spark
     */
    public static function limparOrdem($ordem) {
        if ($custorder = CustomerOrder::where(['state' => 800, 'externalnumber' => $ordem])->first()) {
            $ordem = substr($custorder->externalnumber, 4, 6);
            $pedido = substr($custorder->externalnumber, -6);
            SC9::where(['C9_FILIAL' => '0101', 'C9_PEDIDO' => $pedido, 'C9_ORDSEP' => $ordem])->update(['C9_BLWMS' => '', 'C9_ORDSEP' => '']);
            IntegracaoSparkRetorno::where('ordem', $custorder->externalnumber)->delete();
            return ['erro' => false, 'mensagem' => 'Estornada Ordem ' . $ordem];
        }
        return ['erro' => true, 'mensagem' => 'Ordem não encontrada ou não Cancelada na SPARK'];
    }

    /**
     * Recebe como parametro uma Collection de IntegracaoSpark e um objeto do tipo SC5
     * Se o cliente for privado, compara os itens protheus e itens spark
     * Caso exista itens ninexistentes na lista de integração dispara email de aviso
     * Função Void
     */
    public static function validarPedidoProtheus($lstItens, SC5 $pedProtheus) {
        $cliente = $pedProtheus->cliente;
        $fornecedor = $pedProtheus->fornecedor;
        if ( ($cliente && @$cliente->A1_SATIV1 != '000001') || (!$cliente && $fornecedor) ) {
            try {
                $itens = collect();
                $sc6 = collect();
                $lstItens->each(function($item) use(&$itens){
                    $itens->push(['pedido' => $item->pedido, 'item' => $item->item, 'produto' => $item->produto, 'quantidade' => intval($item->quantidade)]);
                });
                
                $pedProtheus->sc6->each(function($item) use(&$sc6) {
                    $sc6->push(['pedido' => $item->C6_NUM, 'item' => $item->C6_ITEM, 'produto' => $item->C6_PRODUTO, 'quantidade' => intval($item->C6_QTDVEN)]);
                });

                $diff = collect();
                $sc6->each(function($item) use(&$diff, $itens){
                    $q = $itens->filter(function($i) use($item) {
                        return trim($i['pedido']) == trim($item['pedido']) && trim($i['item']) == trim($item['item']) && trim($i['produto']) == trim($item['produto']) && $i['quantidade'] == $item['quantidade'];
                    });
                    if ($q->count() == 0) {
                        $diff->push($item);
                    }
                });

                if ($diff->count() > 0) {
                    $message = (new PedidoIncompletoMail($pedProtheus, $diff))->onQueue('emails');
                    $mail = Mail::to('ti@medlive.com.br');
                    if ($u = Usuario::where('vendedor', $pedProtheus->C5_VEND1)->first()) {
                        $mail->cc($u->email);
                    }
                    $mail->queue($message);
                }
                return true;
            } catch (\Exception $ex) {
                Log::channel('ped_incompleto')->error($ex->getMessage());
                return false;
            }
        }
    }


    /**
     * Função que recebe como parâmetros:
     * SA1 $cliente
     * SB1 $produto
     * SC6 $item do pedido
     * 
     * Realiza a validação e retorno de lote e dias de validade curta para posterior montagem da estrutura de Ordem para o WS SPARK
     * Aplica regras para definição do retorno
     */
    public static function defineLoteValidade(SA1 $cliente, SB1 $produto, SC6 $itemped) {
        if ($itemped->C6_LTFIXO == 'S' || $cliente->A1_SATIV1 == '000001') {
            return [
                'lote' => $itemped->C6_LOTECTL,
                'validade' => 0
            ];
        } else {
            $retorno = [ 'lote' => '', 'validade' => 0 ];
            if (in_array($produto->B1_TIPO ,explode(';', Parametro::getParametro('prod_validade_curta'))) && $cliente->A1_MDIAVLT > 0) {
                $retorno['validade'] = intval($cliente->A1_MDIAVLT);
            }
            return $retorno;
        }
    }

    /**
     * Função que porcessa ordens para realizar a descida para a Spark
     */
    public static function processaOrdem(SC5 $sc5, $prioridade) {
        //Reserva um numero de ordem
        $ordem = IntegracaoSpark::geraNumOrdem('0101', $sc5->C5_NUM);
        Log::channel('spark')->info('Ordem reservada ' . $ordem);

        //Verifica se a quantidade a descer + spark não é maior que a quantidade vendida
        Log::channel('spark')->info('Verificando C6_QTDVEN dos itens');
        if ($erros = IntegracaoSpark::validaQuantidade($sc5)) {
            Log::channel('spark')->info('Erros C6_QTDVEN encontrados' . $erros);
            return [
                "pedido" => $sc5->C5_NUM,
                "ordem" => $ordem,
                "erro" => true,
                "mensagem" => $erros
            ];
        }

        //Controle de integridade
        $customorder = CustomerOrder::where(['entity_lock' => 0, 'externalnumber' => $ordem])->first();
        if ($customorder) {
            return [
                "pedido" => $sc5->C5_NUM,
                "ordem" => $ordem,
                "erro" => true,
                "mensagem" => "Ordem já existe na Spark"
            ];
        }
        //
        $itens = [];
        //Para cada grupo aglutina a quantidade e gera o itemcom base na C9
        foreach ($sc5->sc6 as $itped) {
            Log::channel('spark')->info('Item ' . $itped->C6_ITEM . '/Produto: ' . $itped->C6_PRODUTO);
            $sc9 = $itped->SC9->filter(function($d) {
                return $d->C9_BLEST == '' && $d->C9_BLCRED == '' && $d->C9_BLWMS == '' && $d->C9_NFISCAL == '';
            });
            Log::channel('spark')->info('SC9 encontrada (recnos): ' . $sc9->implode('R_E_C_N_O_', ','));
            $sc9 = $sc9->groupBy(function($i){ return $i->C9_PRODUTO . $i->C9_ITEM; });
            Log::channel('spark')->info('SC9 agrupadas: ' . $sc9->keys());
            foreach ($sc9 as $grupo => $itensC9) {
                //Se não tem cliente (devolução a fornecedor) pega o lote do pedido
                $loteValido = $sc5->cliente ? IntegracaoSpark::defineLoteValidade($sc5->cliente, $itped->produto, $itped) : ['lote' => $itped->C6_LOTECTL, 'validade' => 0];
                $aux = IntegracaoSpark::create([
                    'filial' => $sc5->C5_FILIAL,
                    'pedido' => $sc5->C5_NUM,
                    'cliente' => $sc5->C5_CLIENTE,
                    'loja' => $sc5->C5_LOJACLI,
                    'item' => $itensC9[0]->C9_ITEM,
                    'sequencia' => $itensC9->implode('C9_SEQUEN',','),
                    'produto' => $itensC9[0]->C9_PRODUTO,
                    'quantidade' => $itensC9->sum('C9_QTDLIB'),
                    'lote_protheus' => $itped->C6_LOTECTL,
                    'lote' => $loteValido['lote'],
                    'ordem' => '',
                    'prioridade' => $prioridade,
                    'operacao' => 'Registrado no integrador',
                    'datahora' => date('Y-m-d H:i:s'),
                    'idusuario' => auth()->user()->idusuario,
                    'recno_sc6' => $itped->R_E_C_N_O_,
                    'recno_sc5' => $sc5->R_E_C_N_O_,
                    'validade_curta' => $loteValido['validade']
                ]);
                Log::channel('spark')->info('Registro no integrador do grupo de SC9: ' . $grupo . '/' . $itensC9[0]->C9_ITEM);
                array_push($itens, $aux);
            }
        }
        //Valida integração x pedido e envia email caso necessário
        //IntegracaoSpark::validarPedidoProtheus(collect($itens), $sc5);
        //
        $teste = IntegracaoSpark::validaSpark($itens);
        Log::channel('spark')->info('Retorno validação pré envio: ' . json_encode($teste));
        if (count($teste['naoexiste']) > 0) {
            $carga = @$sc5->transportadora ? $sc5->transportadora->A4_COD . '-' . $sc5->transportadora->A4_NREDUZ : '';
            $destino = @$sc5->transportadora ? $sc5->transportadora->A4_ENDPAD : '';
            $comment = IntegracaoSpark::montaComment($sc5->R_E_C_N_O_);
            //Chama WebService
            $resultWS = IntegracaoSpark::orderSt($sc5->C5_NUM, $teste['naoexiste'], $prioridade, $ordem, $destino, $carga, $comment);
            //
            Log::channel('spark')->info('Retorno execução Spark: ' . json_encode($resultWS));
            foreach($teste['naoexiste'] as $item) {
                //Registra no Tracker
                $c = $item->replicate();
                if (!$resultWS['erro']) {
                    IntegracaoSpark::setaStatusC9($item->recno_sc6, substr($ordem, 4, 6));
                    $c->ordem = substr($ordem, 4, 6);
                    $c->ida_spark = date('Y-m-d H:i:s');
                    $c->operacao = 'Registrado no SPARK';
                } else {
                    $c->operacao = 'Falha ao registrar no SPARK';
                    $c->mensagem = $resultWS['mensagem'];
                    $erro = true;
                    $msg = $resultWS['mensagem'];
                }
                $c->save();
            }
        }
        foreach($teste['existe'] as $item) {
            IntegracaoSpark::setaStatusC9($item->recno_sc6, $item->ordem);
            $z = $item->replicate();
            $z->operacao = 'Já existe no SPARK';
            $z->save();
        }
        Log::channel('spark')->info('Final da execução do pedido : ' . $sc5->C5_NUM);

        return [
            "pedido" => $sc5->C5_NUM,
            "ordem" => $ordem,
            "erro" => @$resultWS['erro'] ? true : false,
            "mensagem" => @$resultWS['erro'] ? $resultWS['mensagem'] : "Pedido {$sc5->C5_NUM} executado!"
        ];
    }

    /**
     * Valida Pedido (SC5) verificando se todos os itens a descer para a Spark não tem quantidade maior do que a C6_QTDVEN
     * retorna os erros encontrados ou false caso esteja tudo OK
     */
    public static function validaQuantidade(SC5 $sc5) {
        $erros = [];
        //Itens para esse pedido já na Spark
        $sql = "
            select 
                mi.item_nr, substring(lc.additionalcontent, 7, 2) as item, sum(coalesce(lc.amountpicked, lc.amount)) as quantidade
            from los_customerorder l
            join los_customerpos lc on lc.order_id = l.id
            join mywms_itemdata mi on mi.id = lc.itemdata_id 
            where substring(l.externalnumber, 12, 6) = '{$sc5->C5_NUM}'
            group by 1,2 
        ";
        $itensSpark = collect(DB::connection('spark')->select(DB::raw($sql)));
        if ($itensSpark->count() == 0) {
            return false;
        }

        foreach ($sc5->sc6 as $itped) {
            $sc9 = $itped->SC9->filter(function($d) {
                return $d->C9_BLEST == '' && $d->C9_BLCRED == '' && $d->C9_BLWMS == '' && $d->C9_NFISCAL == '';
            });
            $sc9 = $sc9->groupBy(function($i){ return $i->C9_PRODUTO . $i->C9_ITEM; });
            foreach ($sc9 as $grupo => $itensC9) {
                $qtdADescer = $itensC9->sum('C9_QTDLIB');
                $item = $itensSpark->where(['item_nr', $itensC9[0]->C9_PRODUTO, 'item' => $itensC9[0]->C9_ITEM])->first();
                $qtdSpark = $item ? $item->quantidade : 0;

                if (($qtdADescer + $qtdSpark) > $itped->C6_QTDVEN) {
                    array_push($erros, "Produto {$itped->C6_PRODUTO} / Item {$itped->C6_ITEM} maior que a quantidade vendida");
                }
            }
        }
        return count($erros) > 0 ? implode('|', $erros) : false;
    }


}

