<?php

namespace App\Jobs;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use Illuminate\Support\Facades\Http;
use Carbon\Carbon;
use DB;
use Illuminate\Support\Facades\Log;

use App\Models\Parametro;
use App\Models\Interplayers\Pedido;
use App\Models\Interplayers\PedidoItem;
use App\Models\Interplayers\WebService;
use App\Models\Protheus\SUA;
use App\Models\Protheus\SUB;
use App\Models\Protheus\SD2;
use App\Models\Protheus\SF2;
use App\Models\Protheus\SB1;
use App\Models\Protheus\SC7;

class IntegracaoInterPlayersJob implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    private $operacao;
    private $webservice;
    /**
     * Create a new job instance.
     *
     * @return void
     */
    public function __construct($operacao) {
        $this->operacao = $operacao;
        $this->webservice = new WebService();
    }

    /**
     * Execute the job.
     *
     * @return void
     */
    public function handle() {
        switch ($this->operacao) {
            case 'env_prepedido':
                $this->enviaPrePedidos();
                break;
            case 'ret_pedidos':
                $this->retornaPedidos();
                break;
            case 'atu_protheus':
                $this->atualizaProtheus();
                break;
            case 'proc_alterados':
                    $this->processaAlterados();
                    break;
            case 'preenche_ped':
                $this->preenchePedido();
                break;
            case 'envia_retorno':
                $this->enviaRetorno();
                break;
            case 'envia_nf':
                $this->enviaNotaFiscal();
                break;
            case 'envia_estoques':
                $this->enviaEstoques();
                break;
            case 'envia_prepedido_compra':
                $this->enviaPrePedidosCompra();
                break;
            case 'ret_pedidos_compra':
                $this->retornaPedidosCompra();
                break;
            case 'consulta_status_ped_compra':
                $this->consultaStatusPedido();
                break;
            case 'consulta_retorno_ped_compra':
                $this->consultaRetorno();
                    break;
            default:
                # code...
                break;
        }
    }

    /**
     * Envia Pré-pedidos
     */
    private function enviaPrePedidos() {
        $pedidos = Pedido::whereNull(['envio_prepedido','alterado'])->where('tipo', 'V')->get();
        Log::channel('pfizer')->info('Preparando pré-pedido:' . $pedidos->toJson());
        $body = [];
        foreach ($pedidos as $pedido) {
            $itens = array();
            foreach ($pedido->itens as $item) {
                $sb1 = $item->produto_sb1;
                $quantidade = $sb1->B1_TIPCONV == 'D' ? intval($item->quantidade) / $sb1->B1_CONV : intval($item->quantidade) * $sb1->B1_CONV;
                $preco = $sb1->B1_TIPCONV == 'D' ? floatval($item->preco) / $quantidade : floatval($item->preco) * $quantidade;
                array_push($itens, [
                    "Ean" => strval($item->ean),
                    "Quantidade" => intval($quantidade),
                    "Preco" => floatval($preco),
                    "Desconto" => floatval($item->desconto),
                    "Lote" => strval($item->lote) 
                ]);
            }
            array_push($body, [
                "CnpjCliente" => strval($pedido->cnpj_cliente),
                "Distribuidores" => [
                      [
                        "CNPJ" => strval($pedido->cnpj_distribuidor),
                        "Ordem" => 0
                      ]
                    ],
                    "Data" => Carbon::create($pedido->data)->toJSON(),
                    "DataProgramada" => Carbon::create($pedido->data_programada)->toJSON(),
                    "NumeroPedidoErp" => strval($pedido->cotacao_erp),
                    "NumeroPedidoCliente" => strval($pedido->cotacao_erp),
                    "Itens" => $itens
            ]);
        }
        if (count($body) > 0) {
            if ($ret = $this->webservice->prePedido($body)) {
                $pedidos->each(function($item) use($ret) { 
                    $item->update([
                        'envio_prepedido' => date('Y-m-d H:i:s'), 
                        'status' => $ret['data']
                    ]); 
                });
            } else {
                throw new \Exception('Falha ao enviar pré-pedido');
            }
        }
    }

    /**
     * Retornar Pré-Pedidos
     */
    private function retornaPedidos() {
        if ($response = $this->webservice->pedidos()) {
            Log::channel('pfizer')->info('Pedidos retornados:' . json_encode($response));
            foreach ((array)$response['data'] as $pedido) {
                //Se for pedido cadastrado no portal
                if ($pedido['numeroPedidoErp'] == '') {
                    DB::transaction(function() use ($pedido){
                        $novo = Pedido::create([
                            'fornecedor' => 'pfizer',
                            'cnpj_cliente' => $pedido['cnpjCliente'],
                            'cnpj_distribuidor' => $pedido['cnpjDistribuidor'],
                            'data' => $pedido['data'],
                            'data_programada' => $pedido['dataProgramada'],
                            'pedido_portal' => $pedido['numeroPedidoPortal'],
                            'pedido_cliente' => $pedido['numeroPedidoCliente'],
                            'envio_prepedido' => date('Y-m-d H:i:s'),
                            'ret_pedido' => date('Y-m-d H:i:s'),
                            'status' => 'Pedido Portal'
                        ]);
                        foreach ($pedido['itens'] as $item) {
                            $sb1 = SB1::where(['B1_FILIAL' => '0101', 'B1_CODGTIN' => $item['ean']])->first();
                            $quantidade = $sb1 ? $sb1->B1_TIPCONV == 'D' ? intval($item['quantidade']) * $sb1->B1_CONV : intval($item['quantidade']) / $sb1->B1_CONV : intval($item['quantidade']);
                            $preco = $sb1 ? $sb1->B1_TIPCONV == 'D' ? floatval($item['preco']) * $item['quantidade'] : floatval($item['preco']) / $item['quantidade'] : floatval($item['preco']) * $item['quantidade'];
                            PedidoItem::create([
                                'idpedido' => $novo->id,
                                'ean' => $item['ean'],
                                'recno_sb1' => $sb1 ? $sb1->R_E_C_N_O_ : 0,
                                'quantidade' => $item['quantidade'],
                                'preco' => $item['preco'],
                                'desconto' => $item['desconto'],
                                'lote' => $item['lote']
                            ]);
                        }
                    });
                    $this->confirmaLeituraPedido($pedido['numeroPedidoPortal']);
                } else { //Se for pedido cadastrado no Protheus
                    $ped = Pedido::where('cotacao_erp', $pedido['numeroPedidoErp'])->first();
                    if ($ped->tipo == 'C') {
                        continue;
                    }
                    //Sinaliza para o pedido nção retornar masi no /pedido e faz a atualização do registro na tabela de integração
                    if ($pedido['status'] == 'AguardandoRetorno') {
                            DB::transaction(function () use($ped, $pedido) {
                                $ped->pedido_portal = $pedido['numeroPedidoPortal'];
                                $ped->ret_pedido = date('Y-m-d H:i:s');
                                $ped->status = $pedido['status'];
                                foreach($pedido['itens'] as $item) {
                                    $it = PedidoItem::where(['idpedido' => $ped->id, 'ean' => $item['ean']])->first();
                                    $sb1 = SB1::where(['B1_FILIAL' => '0101', 'B1_CODGTIN' => $item['ean']])->first();
                                    $quantidade = $sb1->B1_TIPCONV == 'D' ? intval($item['quantidade']) * $sb1->B1_CONV : intval($item['quantidade']) / $sb1->B1_CONV;
                                    $preco = $sb1->B1_TIPCONV == 'D' ? floatval($item['preco']) * $item['quantidade'] : floatval($item['preco']) / $item['quantidade'];
                                    $it->quantidade = $quantidade;
                                    $it->preco = $preco;
                                    $it->desconto = $item['desconto'];
                                    $it->lote = $item['lote'];
                                    $it->erro_proc = $item['erroProcessamento'];
                                    $it->save();
                                }
                                $ped->save();
                            }, 5);
                            $this->confirmaLeituraPedido($pedido['numeroPedidoPortal']);
                    } else {
                        $ped->pedido_portal = $pedido['numeroPedidoPortal'];
                        $ped->status = $pedido['status'];
                        $ped->erro_proc = $pedido['erroProcessamento'];
                        if ($pedido['status'] == 'Rejeitado') {
                            $ped->ret_pedido = date('Y-m-d H:i:s');
                            $this->confirmaLeituraPedido($pedido['numeroPedidoPortal']);
                        }
                        $ped->save();
                    }
                }
            }
        } else {
            throw new \Exception('Falha ao ler pedidos na interplayers');
        }
    }

    /**
     * Confirma leitura de pedido
     * Recebe o numero pedido portal como parametro
     * Retorna True caso tenha sucesso ou false caso contrario
     */
    private function confirmaLeituraPedido($pedidoPortal) {
        return $this->webservice->gravaPedidosImportados($pedidoPortal);
    }

    private function atualizaProtheus() {
        $aptos = Pedido::whereNull(['atualizado_erp','alterado','envio_cancel'])->whereNotNull(['ret_pedido','pedido_portal','cotacao_erp'])->where('status', '<>', 'Rejeitado')->where('tipo', 'V')->with('itens.item_sub:UB_NUM,UB_PRODUTO,R_E_C_N_O_')->get();
        foreach ($aptos as $pedido) {
            $cotacao = SUA::where('UA_NUM', $pedido->cotacao_erp)->with('itens:UB_FILIAL,UB_NUM,UB_STATINT,R_E_C_N_O_,UB_PRODUTO')->first(['UA_FILIAL','UA_NUM','R_E_C_N_O_','UA_STATINT']);
            DB::transaction(function () use($cotacao, $pedido) {
                foreach ($pedido->itens as $i) {
                    $sub = $i->item_sub;
                    $sub->UB_QUANT = $i->quantidade;
                    $sub->UB_VRUNIT = $i->preco / $i->quantidade;
                    $sub->UB_VLRITEM = $i->preco;
                    $sub->UB_STATINT = '   ';
                    $sub->UB_PEDINT = $pedido->pedido_portal;
                    $sub->UB_ERRINT = strval($i->erro_proc);
                    $sub->save();
                }
                if ($pedido->status == 'Rejeitado') {
                    $cotacao->UA_ERRINT = strval($pedido->erro_proc);
                } else {
                    $cotacao->UA_STATINT = '';
                    $cotacao->UA_PEDINT = $pedido->pedido_portal;
                }
                $cotacao->save();

                $pedido->atualizado_erp = date('Y-m-d H:i:s');
                $pedido->save();
            }, 5);
        }
        Log::channel('pfizer')->info('Atualizado cotação protheus para:' . $aptos->toJson());
    }

    /**
     * Verifica e atualiza campo pedido_cliente
     */
    private function preenchePedido() {
        $sempedido = Pedido::whereNull(['pedido_erp','alterado','envio_cancel'])->whereNotNull(['ret_pedido','pedido_portal'])->where('tipo', 'V')->get();
        foreach ($sempedido as $pedido) {
            if ($sub = SUB::where('UB_NUM', $pedido->cotacao_erp)->first()) {
                if ($sub->UB_NUMPV && $sub->UB_NUMPV != '') {
                    $pedido->pedido_erp = $sub->UB_NUMPV;
                    $pedido->save();
                    Log::channel('pfizer')->info('Preenchido pedido para:' . $pedido->toJson());
                }
            }
        }
    }

    /**
     * Verifica quais cotações já possuem nota fiscal na sd2 e envia o retorno
     */
    private function enviaRetorno() {
        $body = [];
        $pedidos = Pedido::whereNull(['nf','serie','alterado','envio_cancel'])->whereNotNull(['pedido_erp','atualizado_erp','pedido_portal'])->where('tipo', 'V')->get();
        $pedidosNF = collect();

        Log::channel('pfizer')->info('Preparando envio de retornos para Pfizer');

        foreach ($pedidos as $pedido) {
            $itensNF = SD2::where(['D2_PEDIDO' => $pedido->pedido_erp])->get();
            if ($itensNF->count() == 0) {
                continue;
            }
            $itens = [];
            foreach ($pedido->itens as $item) {
                $sd2 = $itensNF->where('D2_COD', $item->produto_sb1->B1_COD);
                $sb1 = $sd2->first()->produto;
                array_push($itens, [
                    "Ean" => $item->ean,
                    'QuantidadeAtendida' => $sb1->B1_TIPCONV == 'D' ? floatval($sd2->sum('D2_QUANT')) / $sb1->B1_CONV : floatval($sd2->sum('D2_QUANT')) * $sb1->B1_CONV,
                    'Motivo' => 0
                ]);
                $item->quantidade_atend = floatval($sd2->sum('D2_QUANT'));
                $item->save();
            }
            array_push($body, [
                'NumeroPedidoPortal' => $pedido->pedido_portal,
                'Itens' => $itens
            ]);
            $pedido->nf = $itensNF->first()->D2_DOC;
            $pedido->serie = $itensNF->first()->D2_SERIE;
            $pedido->save();

            $pedidosNF->push($pedido);
        }
        if (count($body) > 0) {
            if ($response = $this->webservice->retorno($body)) {
                foreach ($response['data'] as $ret) {
                    if ($ret['status'] == 'Sucesso') {
                        Log::channel('pfizer')->info('Pedido retornado: ' . json_encode($ret));
                        Pedido::where('pedido_portal', $ret['numeroPedido'])->update([
                            'envio_retorno' => date('Y-m-d H:i:s'),
                            'status' => $ret['motivo'],
                            'erro_proc' => null
                        ]);
                    } else {
                        Log::channel('pfizer')->info('Pedido não retornado: ' . json_encode($ret));
                        Pedido::where('pedido_portal', $ret['numeroPedido'])->update([
                            'envio_retorno' => date('Y-m-d H:i:s'),
                            'status' => 'Retorno não aceito',
                            'erro_proc' => $ret['motivo']
                        ]);
                    }
                }
                $pedidosNF->each(function($p) use($response) { 
                    $p->update(['envio_retorno' => date('Y-m-d H:i:s')]);
                });
            } else {
                throw new \Exception(json_encode($response['Errors']));
            }
        }
    }

    /**
     * Verifica quais pedidos na tabela de integração possuem nota fiscal e retorno porém ainda não foi enviada a nota na para a interplayers
     */
    private function enviaNotaFiscal() {
        $pedidos = Pedido::whereNotNull(['envio_retorno','nf','serie','pedido_erp'])->whereNull(['alterado','envio_nf','envio_cancel'])->where('tipo', 'V')->get();
        Log::channel('pfizer')->info('Inicio Envio de Notas Fiscais: ' . $pedidos->toJson());
        $body = [];
        foreach ($pedidos as $pedido) {
            $nf = SF2::where(['F2_DOC' => $pedido->nf, 'F2_SERIE' => $pedido->serie])->first();
            $itens = [];
            foreach ($nf->itens as $sd2) {
                array_push($itens, [
                    'EAN' => trim($sd2->produto->B1_CODGTIN),
                    'UnidadeMedida' => trim($sd2->D2_UM),
                    'Quantidade' => floatval($sd2->D2_QUANT),
                    'ValorBruto' => floatval($sd2->D2_VALBRUT),
                    'ValorLiquido' => floatval($sd2->D2_TOTAL),
                    'PrecoBrutoUnitario' => floatval($sd2->D2_PRUNI),
                    'PrecoLiquidoUnitario' => floatval($sd2->D2_PRCVEN),
                    'PercentualDescontoComercial' => floatval($sd2->D2_DESC),
                    'ValorDescontoComercial' => floatval($sd2->D2_DESCON),
                    'AliquotaIPI' => floatval($sd2->D2_IPI),
                    'ValorUnitarioIPI' => floatval($sd2->D2_VALIPI),
                    'AliquotaICMS' => floatval($sd2->D2_PICM),
                    'ValorICMS' => floatval($sd2->D2_VALICM),
                    'Lote' => $sd2->D2_LOTE,
                    'QuantidadeLote' => floatval($sd2->D2_QUANT),
                    'DataValidadeLote' => Carbon::createFromFormat('Ymd', $sd2->D2_DTVALID)->toJSON()
                ]);
            }
            array_push($body, [
                'NumeroPedidoPortal' => $pedido->pedido_portal,
                'NumeroNotaFiscal' => $pedido->nf,
                'SerieNotaFiscal' => $pedido->serie,
                'DataEmissao' => Carbon::createFromFormat('Y-m-d', $nf->F2_EMISSAO)->toJSON(),
                'DataEntrega' => Carbon::createFromFormat('Y-m-d', $nf->F2_EMISSAO)->toJSON(),
                'CFOP' => trim($nf->itens->first()->D2_CF),
                'CNPJCliente' => $pedido->cnpj_cliente,
                'CNPJDistribuidor' => $pedido->cnpj_distribuidor,
                'EstadoDistribuidor' => 'RS',
                'IEDistribuidor' => '1560020579',
                'ValorLinhasNota' => floatval($nf->F2_VALBRUT),
                'ValorDescontos' => floatval($nf->itens->sum('D2_DESCON')),
                'ValorSeguro' => floatval($nf->itens->sum('D2_SEGURO')),
                'ValorBaseCalculoICMS' => floatval($nf->F2_BASICM),
                'ValorTotalICMS' => floatval($nf->F2_VALICM),
                'ValorBaseCalculoICMSSubst' => floatval($nf->F2_BRICMS),
                'ValorTotalICMSSubst' => floatval($nf->F2_ICMSRET),
                'ValorTotalIPI' => floatval($nf->F2_VALIPI),
                'ValorTotalNota' => floatval($nf->F2_VALBRUT),
                'Itens' => $itens,
            ]);
            
        }
        if (count($body) > 0) {
            if ($response = $this->webservice->notafiscal($body)) {
                foreach ($response['data'] as $ret) {
                    if ($ret['status'] == 'Sucesso') {
                        Log::channel('pfizer')->info('Nota Fiscais Processada: ' . json_encode($ret));
                        Pedido::where('pedido_portal', $ret['numeroPedido'])->update([
                            'envio_nf' => date('Y-m-d H:i:s'),
                            'status' => $ret['motivo'],
                            'erro_proc' => null
                        ]);
                    } else {
                        Log::channel('pfizer')->info('Nota Fiscais Não Processada: ' . json_encode($ret));
                        Pedido::where('pedido_portal', $ret['numeroPedido'])->update([
                            'envio_nf' => date('Y-m-d H:i:s'),
                            'status' => 'NF não aceita',
                            'erro_proc' => $ret['motivo'] 
                        ]);
                    }
                }
            } else {
                throw new \Exception(json_encode($response));
            }
        }
    }

    /**
     * Realiza a limpeza dos pedidos com a flag alterado e que não estejam deletados
     */
    private function processaAlterados() {
        $alterados = Pedido::whereNotNull('alterado')->where('tipo', 'V')->get();
        Log::channel('pfizer')->info('Processando Alterados: ' . $alterados->toJson());
        $body = [];
        foreach($alterados as $pedido) {
            //Ainda não enviou nada então delete todos os itens e o pedido
            if (!$pedido->envio_prepedido) {
                $pedido->itens->each(function($item) {
                    $item->delete();
                });
                $pedido->delete();
            } else if ($pedido->pedido_portal){
                $itens = [];
                $pedido->itens->each(function($item) use (&$itens){
                    array_push($itens, [
                        'Ean' => $item->ean,
                        'QuantidadeAtendida' => 0,
                        'Motivo' => 97 //Item reprovado pelo consultor
                    ]);
                });    
                array_push($body, [
                    'NumeroPedidoPortal' => $pedido->pedido_portal,
                    'Itens' => $itens
                ]);
            }
        }
        if (count($body) > 0) {
            if ($response = $this->webservice->retorno($body)) {
                if ($response['success']) {
                    $alterados->each(function($p) use($response) { 
                        $p->delete(); 
                        $p->itens->each(function($i){ $i->delete(); });  
                    });
                } else {
                    throw new \Exception(json_encode($response['Errors']));
                }
            }
        }
    }

    /**
     * Envio de relatório de estoques
     */
    private function enviaEstoques() {
        $dados = DB::connection('protheus')->select(DB::raw("
            SELECT
                B1_COD,
                B1_CODGTIN,
                B2_QATU AS FISICO,
                COALESCE((
                    SELECT SUM(D2_QUANT) FROM SD2010 WITH(NOLOCK) WHERE D2_FILIAL = B1_FILIAL AND D2_COD = B1_COD AND CAST(D2_EMISSAO AS DATE) = GETDATE() AND SD2010.D_E_L_E_T_ <> '*'
                ), 0) AS DEMANDA,
                COALESCE((
                    SELECT 
                        SUM(D1_QUANT) 
                    FROM SD1010 WITH(NOLOCK)
                    JOIN SF1010 WITH(NOLOCK) ON F1_FILIAL = D1_FILIAL AND F1_DOC = D1_DOC AND F1_SERIE = D1_SERIE AND F1_FORNECE = D1_FORNECE AND D1_LOJA = F1_LOJA 
                    WHERE SD1010.D_E_L_E_T_ <> '*' AND D1_COD = B1_COD AND D1_FILIAL = B1_FILIAL AND F1_STATUS = ''
                ), 0) AS TRANSITO
            FROM SB1010 WITH(NOLOCK)
            JOIN SB2010 WITH(NOLOCK) ON B2_FILIAL = B1_FILIAL AND B2_COD = B1_COD AND B2_LOCAL = '01'
            WHERE B1_MCODF = '00421' AND B1_LOJFAB = '01' AND SB1010.D_E_L_E_T_ <> '*' AND B1_CODGTIN <> ''
        "));
        
        $itens = [];
        foreach ($dados as $item) {
            array_push($itens, [
                'Ean' => trim($item->B1_CODGTIN),
                'QuantidadeFisico' => floatval($item->FISICO),
                'QuantidadeDemanda' => floatval($item->DEMANDA),
                'QuantidadePendencia' => 0,
                'QuantidadeTransito' => floatval($item->TRANSITO)
            ]);
        }

        $body = [
            'CNPJDistribuidor' => '07752236000123',
            'Itens' => $itens
        ];

        if ($response = $this->webservice->estoques($body)) {
            return true;
        } else {
            throw new \Exception('Falha ao enviar estoques');
        }
    }

    /**
     * Envia Pré-pedidos de compra
     */
    private function enviaPrePedidosCompra() {
        $pedidos = Pedido::whereNull(['envio_prepedido','alterado'])->where('tipo', 'C')->get();
        Log::channel('pfizer')->info('Preparando pré-pedido de compra:' . $pedidos->toJson());
        $body = [];
        foreach ($pedidos as $pedido) {
            $itens = array();
            foreach ($pedido->itens as $item) {
                $sb1 = $item->produto_sb1;
                $quantidade = $sb1->B1_TIPCONV == 'D' ? intval($item->quantidade) / $sb1->B1_CONV : intval($item->quantidade) * $sb1->B1_CONV;
                $preco = $sb1->B1_TIPCONV == 'D' ? floatval($item->preco) / $quantidade : floatval($item->preco) * $quantidade;
                array_push($itens, [
                    "Ean" => strval($item->ean),
                    "Quantidade" => intval($quantidade),
                    "Preco" => floatval($preco),
                    "Desconto" => floatval($item->desconto),
                    "Lote" => strval($item->lote) 
                ]);
            }
            array_push($body, [
                "CnpjCliente" => strval($pedido->cnpj_cliente),
                "Distribuidores" => [
                      [
                        "CNPJ" => strval($pedido->cnpj_distribuidor),
                        "Ordem" => 0
                      ]
                    ],
                    "Data" => Carbon::create($pedido->data)->toJSON(),
                    "DataProgramada" => Carbon::create($pedido->data_programada)->toJSON(),
                    "NumeroPedidoErp" => strval($pedido->pedido_erp),
                    "NumeroPedidoCliente" => strval($pedido->pedido_erp),
                    "Itens" => $itens
            ]);
        }
        if (count($body) > 0) {
            if ($response = $this->webservice->prePedido($body)) {
                $pedidos->each(function($item) use($response) { 
                    $item->update([
                        'envio_prepedido' => date('Y-m-d H:i:s'), 
                        'status' => $response['data']
                    ]); 
                });
            } else {
                throw new \Exception('Falha ao enviar pré-pedido');
            }
        }
    }


    /**
     * Retorna pedidos de compra da Pfizer
     */
    private function retornaPedidosCompra() {
        Log::channel('pfizer')->info('Retornando pedidos de Compra');
        if ($response = $this->webservice->pedidos()) {
            Log::channel('pfizer')->info('Pedidos de compra retornados:' . json_encode($response));
            foreach ((array)$response['data'] as $pedido) {
                $ped = Pedido::where('pedido_erp', $pedido['numeroPedidoErp'])->first();
                //Sinaliza para o pedido nção retornar masi no /pedido e faz a atualização do registro na tabela de integração
                $ped->pedido_portal = $pedido['numeroPedidoPortal'];
                $ped->status = $pedido['status'];
                $ped->erro_proc = $pedido['erroProcessamento'];
                $ped->ret_pedido = date('Y-m-d H:i:s');
                $ped->save();

                $this->confirmaLeituraPedido($pedido['numeroPedidoPortal']);
            }
        } else {
            throw new \Exception('Falha ao ler pedidos na interplayers');
        }
    }

    /**
     * Consulta status de pedidos e atualiza valores quando aprovado pela Pfizer
     */
    private function consultaStatusPedido() {
        Log::channel('pfizer')->info('Consulta status de pedidos de compra');
        $pedidos = Pedido::whereNotNull(['envio_prepedido','ret_pedido'])->whereNull('envio_retorno')->where('tipo', 'C')->get();
        foreach ($pedidos as $pedido) {
            $response = $this->webservice->pedido($pedido->pedido_portal);
            if ($response) {
                Log::channel('pfizer')->info('Pedidos de compra retornado:' . json_encode($response));
                foreach ((array)$response['data'] as $pedidoRet) {
                    //Sinaliza para o pedido nção retornar masi no /pedido e faz a atualização do registro na tabela de integração
                    $pedido->status = $pedidoRet['status'];
                    $pedido->erro_proc = $pedidoRet['erroProcessamento'];
                    if ($pedido->status == 'RetornoProcessado') {
                        foreach ($pedidoRet['itens'] as $item) {
                            $i = $pedido->itens->filter(function($i) use($item) { return trim($i->ean) == $item['ean']; })->first();
                            $i->preco = $item['preco'];
                            $i->erro_proc = $item['erroProcessamento'];
                            $i->quantidade_solicitada = $item['quantidade'];
                            $i->save();
                        }
                        $pedido->envio_retorno = date('Y-m-d H:i:s');
                    }
                    $pedido->save();
                }
            }
        }
    }


    /**
     * Consulta retorno de pedidos e atualiza valores quando aprovado pela Pfizer
     */
    private function consultaRetorno() {
        Log::channel('pfizer')->info('Consulta retornos de pedidos de compra');
        $pedidos = Pedido::whereNotNull(['envio_prepedido','ret_pedido','envio_retorno'])->whereNull('atualizado_erp')->where('tipo', 'C')->get();
        foreach ($pedidos as $pedido) {
            $response = $this->webservice->consultaRetorno($pedido->pedido_portal);
            if ($response) {
                Log::channel('pfizer')->info('Pedidos de compra retornado:' . json_encode($response));
                $pedidoRet = $response['data'];
                if ($pedidoRet) {
                    foreach ($pedidoRet['itens'] as $item) {
                        $i = $pedido->itens->filter(function($i) use($item) { return trim($i->ean) == $item['ean']; })->first();
                        $sb1 = $i->produto_sb1;
                        $quantidade = $sb1->B1_TIPCONV == 'D' ? intval($item['quantidadeAtendida']) * $sb1->B1_CONV : intval($item['quantidadeAtendida']) / $sb1->B1_CONV;
                        $preco = floatval($i->preco) * intval($item['quantidadeAtendida']);

                        $i->quantidade_atend = $quantidade;
                        $i->preco = $preco;
                        $i->desconto = $item['desconto'];
                        $i->motivo_retorno = $item['motivo'];
                        $i->save();
                        
                        if ($i->quantidade_atend > 0) {
                            $sc7 = $i->recno_sc7 ? SC7::find($i->recno_sc7) : SC7::where(['C7_FILIAL' => '0101', 'C7_NUM' => $pedido->pedido_erp, 'C7_PRODUTO' => $sb1->B1_COD])->first();
                            if ($sc7) {
                                $sc7->update([
                                    'C7_QUANT' => $i->quantidade_atend,
                                    'C7_DESC' => $i->desconto,
                                    'C7_PRECO' => $i->preco / $i->quantidade_atend,
                                    'C7_TOTAL' => $i->preco
                                ]);
                            }
                        }
                    }
                    $pedido->atualizado_erp = date('Y-m-d H:i:s');
                    $pedido->save();
                }
            }
        }
    }
}
