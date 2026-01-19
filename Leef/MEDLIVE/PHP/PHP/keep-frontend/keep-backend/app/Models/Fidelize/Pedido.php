<?php

namespace App\Models\Fidelize;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Http;

use App\Models\Protheus\SA1;
use App\Models\Protheus\SC5;
use App\Models\Protheus\SUA;
use App\Models\Protheus\SB1;

class Pedido extends Model {
    protected $fillable = [ 'id','order_code','industry_code','customer_code','is_free_good_discount','wholesaler_order_code','order_payment_term','reason','consideration','processed_at','invoice_at','delivery_forecast_at',
                            'response_send_at','invoice_send_at','cancel_send_at','recno_sua','recno_sc5','rejected_at' ];
    protected $table = 'fidelize_pedidos';
    protected $primaryKey = 'id';
    public $incrementing = false;

    public function getStatusAttribute() {
        if (!$this->recno_sua && !$this->rejected_at) {
            return 'Pendente Cotação';
        } elseif ($this->rejected_at) {
            return 'Pedido Rejeitado';
        } elseif ($this->cancel_send_at) {
            return 'Pedido Cancelado';
        } elseif ($this->recno_sc5 && $this->invoice_send_at) {
            return 'Nota Fiscal enviada';
        } elseif ($this->recno_sc5 && $this->response_send_at) {
            return 'Resposta encaminhada';
        } elseif ($this->recno_sc5) {
            return 'Pedido Gerado';
        } elseif ($this->recno_sua) {
            return 'Cotação Gerada';
        }
    }
    
    public function itens() {
        return $this->hasMany(PedidoItem::class, 'idpedido', 'id');
    }

    public function cliente() {
        return $this->belongsTo(SA1::class, 'customer_code', 'A1_CGC')->select('A1_COD','A1_LOJA','A1_NOME','A1_NREDUZ','A1_CGC');
    }

    public function pedido() {
        return $this->belongsTo(SC5::class, 'recno_sc5', 'R_E_C_N_O_')->select('C5_FILIAL','C5_NUM','R_E_C_N_O_');
    }

    public function cotacao() {
        return $this->belongsTo(SUA::class, 'recno_sua', 'R_E_C_N_O_')->select('UA_NUM','R_E_C_N_O_');
    }

    /**
     * Converte uma ordem Fidelize em Cotação do CallCenter 
     * $itens: Array de PedidoItem Selecionados
     * $ordem: Objeto Pedido para busca de informações
     */
    public static function converterCotacao(Pedido $ordem, array $itens) {
        $ret = ['erro' => false, 'cotacao' => '', 'recno' => null ];
        $body = [
            'CNPJ' => $ordem->customer_code,
            'VENDEDOR' => '000167', //FIXO ABBOTT
            'OPERADOR' => auth()->user()->vendedor,
            'PRODUTOS' => []
        ];
        foreach ($itens as $item) {
            array_push($body['PRODUTOS'], [
                'CODIGO' => '',
                'EAN' => $item->ean,
                'QUANTIDADE' => floatval($item->amount),
                'VALOR' => floatval($item->net_value)
            ]);
        }
        $response = Http::post(config('protheus.webservice.rest.inclusao_cotacao'), $body);
        $response->throw();
        $response = $response->json();
        if (@$response['errorCode'] === '0') {
            $ret['cotacao'] = $response['cotacao'];
            $ret['recno'] = $response['recno'];

            $ordem->processed_at = date('Y-m-d H:i:s');
            $ordem->recno_sua = $response['recno'];
            $ordem->save();
        } else {
            $ret['erro'] = true;
        }

        return $ret;
    }

    /**
     * Atualizar registro
     * Verifica quais registroas cuja cotação já tem pedido 
     */
    public static function verificaPedido() {
        $candidatos = Pedido::whereNull(['recno_sc5','response_send_at','cancel_send_at'])->whereNotNull('recno_sua')->get();
        foreach ($candidatos as $pedido) {
            $sua = SUA::find($pedido->recno_sua);
            if ($sc5 = $sua->itens->first()->pedido){
                $pedido->recno_sc5 = $sc5->R_E_C_N_O_;
                $pedido->wholesaler_order_code = $sc5->C5_NUM;
                $pedido->save();
            }
        }
    }


    /**
     * Verifica e valida itens
     * Analisa Pedido e retorna false caso o pedido não possa ser respondido ou a lista de itens para enviar a resposta
     */
    public static function analisarPedido(Pedido $pedidoFidelize) {
        if ($sc5 = SC5::find($pedidoFidelize->recno_sc5)) {
            $retorno = [];
            //Se possui nota
            if ($sc5->itensnota->count() > 0) {
                $itensnota = $sc5->itensnota;
                foreach ($pedidoFidelize->itens as $itemfidelize) {
                    //Verifica se o itemfidelize está na nf
                    $obj = [
                        'ean' => $itemfidelize->ean,
                        'monitored' => $itemfidelize->monitored ? 'true' : 'false'
                    ];

                    $sb1 = SB1::where(['B1_FILIAL' => '0101', 'B1_CODGTIN' => $itemfidelize->ean])->first();
                    $quantidade = $sb1->converterQuantidade(true, floatval($sd2->sum('D2_QUANT')));

                    $sd2 = $itensnota->filter(function($i) use($sb1) {
                        return $sb1->B1_COD == $i->D2_COD;
                    });
                    if ($sd2->count() > 0) {
                        $obj['response_amount'] = $quantidade;
                        $obj['unit_discount_percentage'] = floatval($itemfidelize->discount_percentage);
                        $obj['unit_discount_value'] = floatval($sd2->sum('D2_TOTAL')) * floatval(($itemfidelize->discount_percentage / 100));
                        $obj['unit_net_value'] = floatval($sd2->sum('D2_TOTAL')) - $obj['unit_discount_value'];
                        $obj['industry_consideration'] = $obj['response_amount'] < $itemfidelize->amount ? '003' : '000';
                    } else {
                        $obj['response_amount'] = 0;
                        $obj['unit_discount_percentage'] = 0;
                        $obj['unit_discount_value'] = 0;
                        $obj['unit_net_value'] = 0;
                        $obj['industry_consideration'] = '201';
                    }
                    array_push($retorno, $obj);
                }
                return $retorno;
            } else {
                return false;
            }
        } else {
            $pedidoFidelize->recno_sc5 = null;
            $pedidoFidelize->save();
        }
    }


}