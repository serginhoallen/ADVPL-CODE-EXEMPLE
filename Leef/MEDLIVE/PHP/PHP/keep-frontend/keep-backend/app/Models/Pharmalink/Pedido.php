<?php

namespace App\Models\Pharmalink;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Http;

class Pedido extends Model {
    protected $fillable = [ 'verLayout','cnpjPedido','cnpjEntrega','faturamento','tipoPedido','origem','controleProjeto','codigoProjeto',
                            'numeroPedidoPharmaLink','numeroPedidoEletronico','numeroPedidoCliente','cnpjDistribuidor','tipoPagamento',
                            'codigoPrazoDeterminado','numeroDiasPrazo','numeroPedidoPrincipa','dtGeraPedidoPDV','hrGeraPedidoPDV',
                            'dtGeraPedidoPLK','hrGeraPedidoPLK','dtEnvioArquivoPLK','hrEnvioArquivoPLK','dtFaturamentoPedido ',
                            'qtdeLinhasDeItens','somaUnidades','valorBrutoPedido','valorLiquidoPedido','leitura','retorno','pedidoProtheus',
                            'notaProtheus','mensagem','cotacaoProtheus','env_cancelamento' ];
    protected $guarded = ['id'];
    protected $table = 'pharmalink_pedidos';
    protected $primaryKey = 'id';
    public $timestamps = false;

    public function itens() {
        return $this->hasMany(PedidoItem::class, 'idpedido', 'id');
    }


    /**
     * Converte uma ordem Fidelize em Cotação do CallCenter 
     * $itens: Array de PedidoItem Selecionados
     * $ordem: Objeto Pedido para busca de informações
     */
    public static function converterCotacao(Pedido $ordem, array $itens) {
        if ($ordem->controleProjeto == 'SDZ') {
            $vendedor = '000164';
            $nome = 'OL SANDOZ';
        } else if ($ordem->controleProjeto == 'NES') {
            $vendedor = '000165';
            $nome = 'OL NESTLE';
        } else if ($ordem->controleProjeto == 'AST') {
            $vendedor = '000178';
            $nome = 'OL ASTELLAS';
        } else {
            throw new \Exception('Pedido sem projeto definido');
        }

        $ret = ['erro' => false, 'cotacao' => '', 'recno' => null ];
        $body = [
            'CNPJ' => $ordem->cnpjPedido,
            'VENDEDOR' => $vendedor,
            'OPERADOR' => auth()->user()->vendedor,
            'PRODUTOS' => []
        ];
        foreach ($itens as $item) {
            array_push($body['PRODUTOS'], [
                'CODIGO' => '',
                'EAN' => $item['ean'],
                'QUANTIDADE' => floatval($item['quantidadePedida']),
                'VALOR' => floatval($item['valorLiquidoUnit']) * floatval($item['quantidadePedida'])
            ]);
        }
        $response = Http::post(config('protheus.webservice.rest.inclusao_cotacao'), $body);
        $response->throw();
        $response = $response->json();
        if (@$response['errorCode'] === '0') {
            $ret['cotacao'] = $response['cotacao'];
            $ret['recno'] = $response['recno'];

            $ordem->cotacaoProtheus = $ret['cotacao'];
            $ordem->save();
        } else {
            $ret['erro'] = true;
        }

        return $ret;
    }
}


