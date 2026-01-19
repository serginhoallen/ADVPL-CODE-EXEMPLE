<?php

namespace App\Jobs;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use Illuminate\Support\Facades\Http;
use Cache;
use Carbon\Carbon;
use DB;
use Log;

use App\Models\Fidelize\Pedido;
use App\Models\Fidelize\PedidoItem;
use App\Models\Fidelize\PedidoAut;
use App\Models\Fidelize\PedidoItemAut;
use App\Models\Protheus\SB1;
use App\Models\Protheus\SUB;
use App\Models\Protheus\SUA;
use App\Models\Protheus\SC6;
use App\Models\Protheus\SD2;
use App\Models\Protheus\SF2;


class IntegracaoFidelizeJob implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    private $funcao;
    private $params;
    /**
     * Create a new job instance.
     *
     * @return void
     */
    public function __construct($funcao, $params = []) {
        $this->funcao = $funcao;
        $this->params = $params;
    }

    /**
     * Execute the job.
     *
     * @return void
     */
    public function handle() {
        $fn = $this->funcao;
        if ($fn == 'enviaNaoAtendimento' ) {
            return $this->{$fn}($this->params['pedido'], $this->params['reason']);
        } elseif ($fn == 'cancelaPedido' ) {
            return $this->{$fn}($this->params['pedido']);
        } else {
            return $this->{$fn}();
        }
    }


    /**
     * Refaz Login na plataforma caso necessário
     */
    private function refreshToken() {
        $auth_data = Cache::get('fidelize_credentials', null);
        $validade = Carbon::create(@$auth_data['validade']);
        $now = Carbon::now();
        if ($now->gt($validade)) {
            $response = Http::post(config('fidelize.host'), [
                'query' => 'mutation createToken { createToken(login: "'. config('fidelize.login') .'", password: "'. config('fidelize.password') .'") { token } }',
                'variables' => []
            ]);
            $response->throw();
            if ($response->successful()) {
                $response = $response->json();
                Cache::put('fidelize_credentials', [
                    'validade' => Carbon::now()->addHours(23)->format('Y-m-d H:i:s'),
                    'token' => $response['data']['createToken']['token']
                ]);
                return $response['data']['createToken']['token'];
            } else {
                throw new \Exception('Erro ao gerar token');
            }
        } else {
            return @$auth_data['token'];
        }
    }

    /**
     * Baixar Ordens pendentes
     * Boolean
     */
    private function getOrders() {
        $token = $this->refreshToken();
        $page = 1;
        $hasmorepages = true;
        do {
            $body = str_replace('#page#', $page, config('fidelize.schemas.orders'));
            $page++;
            $response = Http::withToken($token)->post(config('fidelize.host'), $body);
            $response->throw();
            if ($response->successful()) {
                $response = $response->json();
                if (count($response['data']) == 0) return;
                if ($response['data']['orders']['total'] == 0) return;
                $total = $response['data']['orders']['total'];
                $to = $response['data']['orders']['to'];
                $orders = $response['data']['orders']['data'];
                foreach ($orders as $order) {
                    DB::transaction(function() use($order) {
                        $pedido = Pedido::create($order);
                        foreach ($order['products'] as $prod) {
                            $pedido->itens()->create($prod);
                        }
                        $this->setAsImported($pedido);
                    });
                }
            }
        } while ($total > $to);
        return true;
    }


    /**
     * Marcar Ordem como importada
     */
    private function setAsImported(Pedido $order) {
        $token = $this->refreshToken();
        $body = config('fidelize.schemas.setOrderAsImported');
        $body = str_replace('#id#', $order->id, $body);
        $body = str_replace('#order_code#', $order->order_code, $body);
        $body = str_replace('#industry_code#', $order->industry_code, $body);
        $response = Http::withToken($token)->post(config('fidelize.host'), $body);
        $response->throw();
        if ($response->successful()) {
            $response = $response->json();
            if (count($response['data']) == 0) {
                throw new \Exception('Não foi possível marcar ordem como importada');
            }
            return true;
        } else {
            return false;
        }
    }

    /**
     * Verifica pedidos
     */
    private function verificaPedidos() {
        return Pedido::verificaPedido();
    }

    /**
     * Verifica pedidos e envia a resposta caso já tenham NF
     */
    private function enviaResposta() {
        $candidatos = Pedido::whereNull(['response_send_at','cancel_send_at'])->whereNotNull(['recno_sua','recno_sc5'])->get();
        foreach ($candidatos as $pedidoFidelize) {
            $body = [];
            if ($itens = Pedido::analisarPedido($pedidoFidelize)) {
                $token = $this->refreshToken();
                $body_items = [];
                foreach ($itens as $item) {
                    $text = config('fidelize.schemas.responseProductInput');
                    $text = str_replace('#ean#', $item['ean'], $text);
                    $text = str_replace('#response_amount#', $item['response_amount'], $text);
                    $text = str_replace('#unit_discount_percentage#', $item['unit_discount_percentage'], $text);
                    $text = str_replace('#unit_discount_value#', $item['unit_discount_value'], $text);
                    $text = str_replace('#unit_net_value#', $item['unit_net_value'], $text);
                    $text = str_replace('#monitored#', $item['monitored'], $text);
                    $text = str_replace('#industry_consideration#', $item['industry_consideration'], $text);
                    array_push($body_items, $text);
                }
                $body = config('fidelize.schemas.createResponse');
                $body = str_replace('#industry_code#', $pedidoFidelize->industry_code, $body);
                $body = str_replace('#order_code#', $pedidoFidelize->order_code, $body);
                $body = str_replace('#wholesaler_code#', '07752236000123', $body);
                $body = str_replace('#wholesaler_order_code#', strval($pedidoFidelize->wholesaler_order_code), $body);
                $body = str_replace('#processed_at#', strval($pedidoFidelize->processed_at), $body);
                $body = str_replace('#reason#', 'ORDER_SUCCESSFULLY_ACCEPTED', $body);
                $body = str_replace('#products#', implode(',', $body_items), $body);

                $response = Http::withToken($token)->post(config('fidelize.host'), $body);
                $response->throw();
                if ($response->successful()) {
                    $response = $response->json();
                    if (count($response['data']) == 0) return;
                    $respBody = $response['data']['createResponse'];
                    DB::transaction(function() use($pedidoFidelize, $respBody){
                        $pedidoFidelize->response_send_at = date('Y-m-d H:i:s');
                        $pedidoFidelize->reason = 'ORDER_SUCCESSFULLY_ACCEPTED';
                        $pedidoFidelize->save();

                        foreach ($respBody['products'] as $product) {
                            $i = $pedidoFidelize->itens->where('ean', $product['ean'])->first();
                            $i->fill($product);
                            $i->save();
                        }
                    });
                }
            }
        }
    }

    /**
     * Envio de Nota Fiscal para a Fidelize
     */
    private function enviaNF() {
        $candidatos = Pedido::whereNotNull(['response_send_at'])->whereNull(['invoice_send_at','rejected_at','cancel_send_at'])->get();
        foreach ($candidatos as $pedidoFidelize) {
            if ($pedidoFidelize->pedido->has('itensnota')) {
                $sf2 = $pedidoFidelize->pedido->itensnota->first()->nota;
                if ($sf2->F2_CHVNFE != '') {
                    $schema = config('fidelize.schemas.createInvoice');
                    $schema_itens = config('fidelize.schemas.invoiceProductInputType');
                    
                    //Cabeçalho
                    $schema = str_replace('#industry_code#', $pedidoFidelize->industry_code, $schema);
                    $schema = str_replace('#order_code#', $pedidoFidelize->order_code, $schema);
                    $schema = str_replace('#wholesaler_code#', '07752236000123', $schema);
                    $schema = str_replace('#customer_code#', $pedidoFidelize->customer_code, $schema);
                    $schema = str_replace('#wholesaler_order_code#', $pedidoFidelize->wholesaler_order_code, $schema);
                    $schema = str_replace('#processed_at#', strval($pedidoFidelize->processed_at), $schema);
                    $schema = str_replace('#invoice_released_on#', date('Y-m-d', strtotime($sf2->F2_EMISSAO)), $schema);
                    $schema = str_replace('#invoice_code#', $sf2->F2_DOC, $schema);
                    $schema = str_replace('#invoice_model#', '55', $schema);
                    $schema = str_replace('#invoice_series#', $sf2->F2_SERIE, $schema);
                    $schema = str_replace('#invoice_danfe_key#', $sf2->F2_CHVNFE, $schema);
                    $schema = str_replace('#invoice_value#', floatval($sf2->F2_VALBRUT), $schema);
                    $schema = str_replace('#invoice_discount#', 0, $schema);

                    $lst_itens = [];
                    foreach($pedidoFidelize->pedido->itensnota as $item) {
                        $texto = $schema_itens;
                        $texto = str_replace('#ean#', $item->produto->B1_CODGTIN, $texto);
                        $texto = str_replace('#invoice_amount#', $item->produto->B1_TIPCONV == 'D' ? $item->D2_QUANT / $item->produto->B1_CONV : $item->D2_QUANT * $item->produto->B1_CONV , $texto);
                        $texto = str_replace('#unit_discount_percentage#', 0, $texto);
                        $texto = str_replace('#unit_discount_value#', 0, $texto);
                        $texto = str_replace('#unit_net_value#', $item->D2_TOTAL, $texto);
                        array_push($lst_itens, $texto);
                    }

                    $schema = str_replace('#products#', implode(',', $lst_itens), $schema);

                    $token = $this->refreshToken();
                    $response = Http::withToken($token)->post(config('fidelize.host'), $schema);
                    $response->throw();
                    if ($response->successful()) {
                        $response = $response->json();
                        if (count($response['data']) == 0) return;
                        $respBody = $response['data']['createInvoice'];
                        DB::transaction(function() use($pedidoFidelize, $respBody){
                            $pedidoFidelize->invoice_at = date('Y-m-d H:i:s');
                            $pedidoFidelize->invoice_send_at = date('Y-m-d H:i:s');
                            $pedidoFidelize->save();
                        });
                    }
                }
            }
        }
    }

    /**
     * Cancela um pedido
     */
    private function cancelaPedido(Pedido $pedido) {
        if (!$pedido->invoice_send_at && $pedido->response_send_at) {
            $schema = config('fidelize.schemas.createCancellation');
            $schema = str_replace('#industry_code#', $pedido->industry_code, $schema);
            $schema = str_replace('#order_code#', $pedido->order_code, $schema);

            $token = $this->refreshToken();
            $response = Http::withToken($token)->post(config('fidelize.host'), $schema);
            $response->throw();
            if ($response->successful()) {
                $response = $response->json();
                if (count($response['data']) == 0) return;
                DB::transaction(function() use($pedido){
                    $pedido->cancel_send_at = date('Y-m-d H:i:s');
                    $pedido->save();
                });
            }
        }
    }

    /**
     * Envia não atendimento 
     */
    private function enviaNaoAtendimento(Pedido $pedido, $reason) {
        $body = [];
        
        $token = $this->refreshToken();
        $body_items = [];
        foreach ($pedido->itens as $item) {
            $text = config('fidelize.schemas.responseProductInput');
            $text = str_replace('#ean#', $item['ean'], $text);
            $text = str_replace('#response_amount#', 0, $text);
            $text = str_replace('#unit_discount_percentage#', $item->discount_percentage, $text);
            $text = str_replace('#unit_discount_value#', 0, $text);
            $text = str_replace('#unit_net_value#', 0, $text);
            $text = str_replace('#monitored#', boolval($item['monitored']) ? 'true' : 'false', $text);
            $text = str_replace('#industry_consideration#', '004', $text);
            array_push($body_items, $text);
        }
        
        $body = config('fidelize.schemas.createResponse');
        $body = str_replace('#industry_code#', $pedido->industry_code, $body);
        $body = str_replace('#order_code#', $pedido->order_code, $body);
        $body = str_replace('#wholesaler_code#', '07752236000123', $body);
        $body = str_replace('#wholesaler_order_code#', '', $body);
        $body = str_replace('#processed_at#', date('Y-m-d H:i:s'), $body);
        $body = str_replace('#reason#', $reason, $body);
        $body = str_replace('#products#', implode(',', $body_items), $body);

        $response = Http::withToken($token)->post(config('fidelize.host'), $body);
        $response->throw();
        if ($response->successful()) {
            $response = $response->json();
            if (count($response['data']) == 0) return;
            $respBody = $response['data']['createResponse'];
            DB::transaction(function() use($pedido, $respBody, $reason){
                $pedido->response_send_at = date('Y-m-d H:i:s');
                $pedido->rejected_at = date('Y-m-d H:i:s');
                $pedido->reason = $reason;
                $pedido->processed_at = date('Y-m-d H:i:s');
                $pedido->save();

                foreach ($respBody['products'] as $product) {
                    $i = $pedido->itens->where('ean', $product['ean'])->first();
                    $i->fill($product);
                    $i->save();
                }
            });
            return $pedido;
        } else {
            return null;
        }
    }

    /**
     * Criar pré pedido no canal autorizador
     */
    /**
     * Verifica pedidos e envia a resposta caso já tenham NF
     */
    private function enviaPrePedido() {
        $candidatos = PedidoAut::where('status', 'New')->get();
        if ($candidatos->count() == 0) return;

        $token = $this->refreshToken();
        $modeloItem = config('fidelize.schemas.groupedOrderProductInput');
        $modeloPedido = config('fidelize.schemas.createGroupedOrder');
        foreach ($candidatos as $pedido) {
            $body = $modeloPedido;
            $body_items = [];
            foreach ($pedido->itens as $item) {
                $text = $modeloItem;

                $sb1 = SB1::where(['B1_FILIAL' => $pedido->filial_erp, 'B1_CODGTIN' => $item->ean])->first();
                $quantidade = $sb1->B1_TIPCONV == 'D' ? intval($item->ordered_quantity) / $sb1->B1_CONV : intval($item->ordered_quantity) * $sb1->B1_CONV;

                $text = str_replace('#ean#', $item->ean, $text);
                $text = str_replace('#ordered_quantity#', $quantidade, $text);
                $text = str_replace('#wholesaler_discount#', intval($item->wholesaler_discount), $text);
                array_push($body_items, $text);
            }
            $body = str_replace('#client_identification#', $pedido->client_identification, $body);
            $body = str_replace('#client_code#', $pedido->client_code, $body);
            $body = str_replace('#products#', implode(',', $body_items), $body);

            $response = Http::withToken($token)->post(config('fidelize.host'), $body);
            $response->throw();
            if ($response->successful()) {
                $response = $response->json();
                if (count($response['data']) == 0) return;
                Log::info($response);
                $respBody = $response['data']['createGroupedOrder'];
                $pedido->commercial_condition = $respBody['commercial_condition'];
                $pedido->total_products = $respBody['total_products'];
                $pedido->total_value = $respBody['total_value'];
                $pedido->idfidelize = $respBody['id'];
                $pedido->status = $respBody['status'];
                $pedido->save();
            }
        }
    }

    /**
     * Retorna pedidos Fidelize
     */
    public function retPedidosAutorizados() {
        $candidatos = PedidoAut::where('status', 'AWAITING_PROCESSING')->get();
        if ($candidatos->count() == 0) return;

        $token = $this->refreshToken();
        $modelo = config('fidelize.schemas.groupedOrder');

        foreach ($candidatos as $pedido) {
            $body = $modelo;
            $body = str_replace('#id#', $pedido->idfidelize, $body);
            $response = Http::withToken($token)->post(config('fidelize.host'), $body);
            $response->throw();
            if ($response->successful()) {
                $respBody = $response['data']['groupedOrder'];
                DB::transaction(function() use($pedido, $respBody){
                    $pedido->commercial_condition = $respBody['commercial_condition'];
                    $pedido->total_products = $respBody['total_products'];
                    $pedido->status = $respBody['status'];
                    foreach ($respBody['products'] as $prod) {
                        $item = PedidoItemAut::where(['grouped_order_id' => $pedido->id, 'ean' => $prod['ean']])->first();
                        $item->wholesaler_discount = $prod['wholesaler_discount'];
                        $item->order_discount = $prod['order_discount'];
                        $item->ordered_quantity = $prod['ordered_quantity'];
                        $item->unit_net_price = $prod['unit_net_price'];
                        $item->total_value = $prod['total_value'];
                        $item->industry_order_code = $prod['industry_order_code'];
                        $item->product_reason = $prod['product_reason'];
                        $item->product_reason_detail = $prod['product_reason_detail'];

                        $item->save();


                        //Atualiza Cotação Protheus
                        $sub = SUB::find($item->recno_sub);
                        $sb1 = SB1::where(['B1_FILIAL' => $sub->UB_FILIAL, 'B1_COD' => $sub->UB_PRODUTO])->first();

                        $quantidade = $sb1->B1_TIPCONV == 'D' ? intval($item->ordered_quantity) * $sb1->B1_CONV : intval($item->ordered_quantity) / $sb1->B1_CONV;
                        $vrunit = $sb1->B1_TIPCONV == 'D' ? floatval($item->unit_net_price) / $sb1->B1_CONV : floatval($item->unit_net_price) * $sb1->B1_CONV;

                        $sub->UB_QUANT = $quantidade;
                        $sub->UB_VRUNIT = $vrunit;
                        $sub->UB_VLRITEM = $item->total_value;
                        
                        if ($item->product_reason == 'ORDER_CREATED_ON_INDUSTRY_OL_PORTAL') {
                            $sub->UB_STATINT = '';
                            $sub->UB_PEDINT = $pedido->idfidelize;
                            $sub->UB_ERRINT = '';
                        } else {
                            $sub->UB_STATINT = 'ABB';
                            $sub->UB_PEDINT = $pedido->idfidelize;
                            $sub->UB_ERRINT = $item->product_reason;
                        }
                        $sub->save();
                    }
                    $pedido->save();

                    SUA::where(['UA_FILIAL' => $pedido->filial_erp, 'UA_NUM' => $pedido->cotacao_erp])->update([
                        'UA_STATINT' => '',
                        'UA_PEDINT' => $pedido->idfidelize
                    ]);
                });
            }
        }

    }

    /**
     * Preenche pedido gerado apartir da cotação
     */
    public function preenchePedido() {
        $candidatos = PedidoAut::where('status', 'AWAITING_ORDER_RESPONSE')->whereNull('pedido_erp')->get();
        foreach ($candidatos as $candidato) {
            if ($sub = SUB::where(['UB_NUM' => $candidato->cotacao_erp, 'UB_STATINT' => ''])->first()) {
                if ($sub->UB_NUMPV && $sub->UB_NUMPV != '') {
                    $candidato->pedido_erp = $sub->UB_NUMPV;
                    $candidato->save();
                }
            }
        }
    }

    /**
     * Envia resposta de atendimento para a fidelize
     */
    public function envRespostaAtendimento() {
        $candidatos = PedidoAut::where('status', 'AWAITING_ORDER_RESPONSE')->whereNotNull('pedido_erp')->get();
        if ($candidatos->count() == 0) return;

        $token = $this->refreshToken();
        $modeloItem = config('fidelize.schemas.groupedResponseProductInput');
        $modeloPedido = config('fidelize.schemas.createGroupedResponse');
        foreach ($candidatos as $candidato) {
            $body = $modeloPedido;
            $body_items = [];
            $sc6 = SC6::where(['C6_FILIAL' => $candidato->filial_erp, 'C6_NUM' => $candidato->pedido_erp])->get();
            foreach ($candidato->itens as $item) {
                $text = $modeloItem;

                $sb1 = SB1::where(['B1_FILIAL' => $candidato->filial_erp, 'B1_CODGTIN' => $item->ean])->whereIn('B1_COD', $sc6->pluck('C6_PRODUTO'))->first();
                $itemPed = $sb1 ? $sc6->firstWhere('C6_PRODUTO', $sb1->B1_COD) : null;

                $quantidade = 0;
                $vlrunit = 0;
                $reason = 'UNBILLED_PRODUCT';
                if ($itemPed) {
                    $quantidade = $sb1->B1_TIPCONV == 'D' ? intval($itemPed->C6_QTDVEN) / $sb1->B1_CONV : intval($itemPed->C6_QTDVEN) * $sb1->B1_CONV;
                    $vlrunit = $sb1->B1_TIPCONV == 'D' ? floatval($itemPed->C6_PRCVEN) * $sb1->B1_CONV : floatval($itemPed->C6_PRCVEN) / $sb1->B1_CONV;
                    $reason = 'PRODUCT_SUCCESSFULLY_ACCEPTED';
                }

                $text = str_replace('#ean#', $item->ean, $text);
                $text = str_replace('#response_quantity#', $quantidade, $text);
                $text = str_replace('#percent_discount#', 0, $text);
                $text = str_replace('#unit_discount_price#', 0, $text);
                $text = str_replace('#unit_net_price#', $vlrunit, $text);
                $text = str_replace('#product_reason#', $reason, $text);
                $text = str_replace('#wholesaler_reason#', $reason, $text);
                array_push($body_items, $text);

                $item->response_quantity = $quantidade;
                $item->save();
            }

            $total = $candidato->itens->where('response_quantity', '>', 0)->sum('total_value');

            $body = str_replace('#date_time_processing#', date('Y-m-d H:i:s'), $body);
            $body = str_replace('#id#', $candidato->idfidelize, $body);
            $body = str_replace('#order_motive#', 'ORDER_SUCCESSFULLY_ACCEPTED', $body);
            $body = str_replace('#products#', implode(',', $body_items), $body);
            $body = str_replace('#total_value#', $total, $body);
            $body = str_replace('#discount_value#', 0, $body);
            $response = Http::withToken($token)->post(config('fidelize.host'), $body);
            $response->throw();
            if ($response->successful()) {
                $respBody = $response['data']['createGroupedResponse'];
                $candidato->status = @$respBody['status'] ?? $candidato->status;
                $candidato->save();
            }
             
        }
    }

    /**
     * Busca nota fiscal dos pedidos aptos
     */
    public function preencheNF() {
        $candidatos = PedidoAut::where('status', 'AWAITING_ORDER_INVOICE')->whereNull('nf_erp')->get();
        foreach ($candidatos as $candidato) {
            $nota = SD2::where(['D2_FILIAL' => $candidato->filial_erp, 'D2_PEDIDO' => $candidato->pedido_erp])->first();
            if ($nota) {
                $candidato->nf_erp = $nota->D2_DOC;
                $candidato->save();
            }
        }
    }

    /**
     * Envia nota fiscal para o canal autorizador
     */
    public function envNotaFiscal() {
        $candidatos = PedidoAut::where('status', 'AWAITING_ORDER_INVOICE')->whereNotNull('nf_erp')->get();
        if ($candidatos->count() == 0) return;

        $token = $this->refreshToken();
        $modeloItem = config('fidelize.schemas.groupedInvoiceProductInput');
        $modeloNota = config('fidelize.schemas.createGroupedInvoice');

        foreach ($candidatos as $candidato) {
            $nota = SF2::where(['F2_FILIAL' => $candidato->filial_erp, 'F2_DOC' => $candidato->nf_erp])->first();
            if ($nota->F2_CHVNFE != '') {
                $body = $modeloNota;
                $body_items = [];
                foreach ($nota->itens as $item) {
                    $text = $modeloItem;

                    $text = str_replace('#ean#', $item->produto->B1_CODGTIN, $text);
                    $text = str_replace('#invoice_quantity#', intval($item->D2_QUANT), $text);
                    $text = str_replace('#percent_discount#', 0, $text);
                    array_push($body_items, $text);
                }

                $body = str_replace('#id#', $candidato->idfidelize, $body);
                $body = str_replace('#date_time_processing#', date('Y-m-d H:i:s'), $body);
                $body = str_replace('#invoice_issue_date#', $nota->F2_EMISSAO, $body);
                $body = str_replace('#invoice_number#', $nota->F2_DOC, $body);
                $body = str_replace('#danfe#', $nota->F2_CHVNFE, $body);
                $body = str_replace('#invoice_value#', $nota->F2_VALBRUT, $body);
                $body = str_replace('#invoice_discount_value#', 0, $body);
                $body = str_replace('#products_total_value#', $nota->F2_VALBRUT, $body);
                $body = str_replace('#invoice_products#', implode(',', $body_items), $body);

                $response = Http::withToken($token)->post(config('fidelize.host'), $body);
                $response->throw();
                if ($response->successful()) {
                    $respBody = $response['data']['createGroupedInvoice'];
                    $candidato->status = $respBody['status'];
                    $candidato->save();
                }
                
            }
        }
    }

    /**
     * Envia cancelamento para o canal autorizador
     */
    public function envCancelAtendimento() {
        $candidatos = PedidoAut::where(['status' => 'AWAITING_ORDER_INVOICE', 'need_cancel' => true])->get();
        if ($candidatos->count() > 0) {
            $token = $this->refreshToken();
            $modeloItem = config('fidelize.schemas.cancellationProductInput');
            $modeloNota = config('fidelize.schemas.createGroupedCancellation');

            foreach ($candidatos as $candidato) {
                $body = $modeloNota;
                $body_items = [];
                foreach ($candidato->itens as $item) {
                    $text = $modeloItem;

                    $text = str_replace('#ean#', $item->ean, $text);
                    array_push($body_items, $text);
                }

                $body = str_replace('#id#', $candidato->idfidelize, $body);
                $body = str_replace('#products#', implode(',', $body_items), $body);

                $response = Http::withToken($token)->post(config('fidelize.host'), $body);
                $response->throw();
                if ($response->successful()) {
                    $respBody = $response['data']['createGroupedCancellation'];
                    $candidato->status = $respBody['status'];
                    $candidato->save();
                }
            }
        }
        //Trata cancelamentos já enviados mas ainda não processados na fidelize
        $candidatos = PedidoAut::where(['status' => 'AWAITING_CANCELLATION_PROCESSING', 'need_cancel' => true])->get();
        foreach ($candidatos as $candidato) {
            $candidato->status = $this->verificaStatus($candidato);
            $candidato->save();
        }
    }

    /**
     * Retorna status de pedido no canal autorizador
     */
    public function verificaStatus(PedidoAut $pedido) {
        $token = $this->refreshToken();
        $modelo = config('fidelize.schemas.groupedOrder');

        $body = $modelo;
        $body = str_replace('#id#', $pedido->idfidelize, $body);
        $response = Http::withToken($token)->post(config('fidelize.host'), $body);
        if ($response->successful()) {
            $respBody = $response['data']['groupedOrder'];
            return $respBody['status'];
        } else {
            return $pedido->status;
        }
            
    }

    /** Atualiza cotação */
    public function preencheCotacao() {
        $candidatos = PedidoAut::where('status', 'PROCESSED')->get();
        if ($candidatos->count() == 0) return;

        $token = $this->refreshToken();
        $modelo = config('fidelize.schemas.groupedOrder');

        foreach ($candidatos as $candidato) {
            $body = $modelo;
            $body = str_replace('#id#', $candidato->idfidelize, $body);
            $response = Http::withToken($token)->post(config('fidelize.host'), $body);
            if ($response->successful()) {
                $respBody = $response['data']['groupedOrder'];
            }
        }
    }
}
