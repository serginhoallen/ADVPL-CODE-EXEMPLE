<?php

namespace App\Models\Interplayers;

use App\Models\KeepModel;
use App\Models\Protheus\SA1;
use DB;

class Pedido extends KeepModel {
    protected $fillable = ['fornecedor','cnpj_cliente','cnpj_distribuidor','data','data_programada','pedido_erp','pedido_cliente','pedido_portal','nf','serie','pre_pedido','envio_prepedido','ret_pedido','envio_retorno','envio_nf',
                            'envio_cancel','envio_devolucao','atualizado_erp','status','erro_proc','alterado','cotacao_erp','tipo'];
    protected $guarded = ['id'];
    protected $table = 'interplayers_pedidos';
    protected $primaryKey = 'id';

    public function itens() {
        return $this->hasMany(PedidoItem::class, 'idpedido');
    }

    public function cliente() {
        return $this->belongsTo(SA1::class, 'cnpj_cliente', 'A1_CGC')->select('A1_COD','A1_LOJA','A1_NOME','A1_NREDUZ','A1_CGC');
    }

    public static function cancelarPedido(Pedido $pedido, array $itens) {
        if ($pedido->envio_nf) return false;

        $ws = new WebService;
        if (!$pedido->envio_retorno) {
            $body = [
                'NumeroPedidoPortal' => $pedido->pedido_portal,
                'Itens' => []
            ];
            foreach ($itens as $item) {
                array_push($body['Itens'], [
                    'Ean' => $item['ean'],
                    'Motivo' => $item['motivo_cancelamento'],
                    'QuantidadeAtendida' => 0,
                    'Desconto' => 0
                ]);
            }
            if ($ws->retorno([$body])) {
                DB::transaction(function() use($itens, $pedido) {
                    foreach ($itens as $item) {
                        PedidoItem::where(['idpedido' => $pedido->id, 'ean' => $item['ean']])->update([
                            'motivo_cancelamento' => $item['motivo_cancelamento'],
                            'cancelamento' => date('Y-m-d H:i:s'),
                            'quantidade_atend' => 0
                        ]);
                        if (!$pedido->itens->firstWhere('cancelamento', null)) {
                            $pedido->envio_cancel = date('Y-m-d H:i:s');
                            $pedido->envio_retorno = date('Y-m-d H:i:s');
                            $pedido->status = 'RetornoProcessado';
                            $pedido->save();
                        }
                    }
                });
                return true;
            } else {
                return false;
            }
        } else {
            $body = [
                'NumeroPedidoPortal' => $pedido->pedido_portal,
                'Itens' => []
            ];
            foreach ($itens as $item) {
                array_push($body['Itens'], [
                    'Ean' => $item['ean'],
                    'Motivo' => $item['motivo_cancelamento']
                ]);
            }
            if ($ws->cancelamento($body)) {
                DB::transaction(function() use($itens, $pedido) {
                    foreach ($itens as $item) {
                        PedidoItem::where(['idpedido' => $pedido->id, 'ean' => $item['ean']])->update([
                            'motivo_cancelamento' => $item['motivo_cancelamento'],
                            'cancelamento' => date('Y-m-d H:i:s')
                        ]);
                        if (!$pedido->itens->firstWhere('cancelamento', null)) {
                            $pedido->envio_cancel = date('Y-m-d');
                            $pedido->save();
                        }
                    }
                });
                return true;
            } else {
                return false;
            }
        }
    }
}


