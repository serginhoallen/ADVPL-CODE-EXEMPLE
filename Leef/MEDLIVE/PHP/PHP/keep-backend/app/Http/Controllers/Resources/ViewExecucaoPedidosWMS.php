<?php

namespace App\Http\Controllers\Resources;
use DB;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Cache;

use App\Models\Protheus\SC5;
use App\Models\IntegracaoSpark;

class ViewExecucaoPedidosWMS extends ResourceController {
    protected $is_view = true;
    protected $colunas = ['C9_PEDIDO','C5_EMISSAO','C9_DATALIB','A1_COD','A1_LOJA','A1_NOME','A1_SATIV1','A3_NOME','C9_LOJA','C9_CARGA','WMS_INF','TOT_FAT','TOT_BON','TOT','VOLUMES','PESOPEDIDO','DAK_BLQCAR','A4_NOME','QTDITENS','DATAHORA','MENSAGEM','MUNICIPIO','TERMOLABIL'];
    
    public function index(Request $request){
        $query = DB::connection('protheus')->table('vw_execucao_pedidos_wms');
        $query = $this->applyParameters($request, $query);

        if ($f = $request->get('filtroclientes', null)) {
            if ($f == '000002') {
                $query->where('A1_SATIV1', '<>', '000001');
            } else {
                $query->where('A1_SATIV1', $f);
            }
        }

        if ($request->boolean('termolabil')) {
            $query->where('TERMOLABIL', 'Sim');
        }

        return resposta($this->fireQuery($request, $query));
    }

    public function gerarOrdensSpark(Request $request) {
        //Parametros do retorno
        $erro = false;
        $msg = '';
        //
        $pedidos = $request->get('pedidos', []);
        $prioridade = $request->get('prioridade', 100);
        $retornos = [];

        //Evitar requisições duplicadas
        $ultimaRequequest = Cache::get('ult_spark_request', '');
        if ($ultimaRequequest == json_encode($pedidos)) {
            Log::channel('spark')->info('Requisição duplicada: ' . json_encode($pedidos));
            return resposta(null, true, 'Requisição duplicada', 204);
        } 
        Cache::put('ult_spark_request', json_encode($pedidos));
        //

        Log::channel('spark')->info('Descendo pedidos: ' . json_encode($pedidos));

        foreach ($pedidos as $pedido) {
            DB::transaction(function() use($pedido, $prioridade, &$retornos){
                Log::channel('spark')->info('Processando pedido ' . $pedido['pedido']);
                //Busca SC5
                $sc5 = SC5::where(['C5_NUM' => $pedido['pedido'], 'C5_CLIENTE' => $pedido['cliente'], 'C5_LOJACLI' => $pedido['loja']])->first();
                //Processa
                array_push($retornos, IntegracaoSpark::processaOrdem($sc5, $prioridade));
            });
        }
        return resposta($retornos, $erro, $msg, $erro ? 204 : 200);
    }

    public function estornarOrdem(Request $request) {
        $request->validate([
            'ordem' => 'required'
        ]);
        $r = IntegracaoSpark::limparOrdem($request->ordem);
        return resposta(null, $r['erro'], $r['mensagem']);
    }
}




