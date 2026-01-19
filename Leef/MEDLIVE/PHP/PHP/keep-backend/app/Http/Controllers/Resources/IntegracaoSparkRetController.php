<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;
use Carbon\Carbon;
use DB;

use App\Jobs\Protheus\PedidosJob;
use App\Models\IntegracaoSparkRetorno;
use App\Models\Spark\CustomerOrder;
use App\Models\Protheus\SF2;

class IntegracaoSparkRetController extends ResourceController {
    protected $is_view = true;
    protected $colunas = ['filial','pedido','ordem','notafiscal','serie','chavenf','volumes_pedido','peso_pedido','cliente','transportadora','municipio','aviso_fat','refaturamento'];

    public function index(Request $request) {
        $query = DB::table('vw_tela_faturamento');
        $query = $this->applyParameters($request, $query);

        if ($f = $request->get('naoimpressos', null)) {
            $query->whereNull('etiqueta_imp');
        }

        $query->where(function($q) use($request){
            if ($f = $request->get('faturadas', null)) {
                $q->whereNotNull('notafiscal');
            } else {
                $q->whereNull('notafiscal');
            }
        });

        if ($filial = $request->get('filial', null)) {
            $query->where('filial', $filial);
        }

        $resource = $this->fireQuery($request, $query);
        return resposta($resource->toArray());
    }

    public function imprimirEtiqueta(Request $request) {
        $request->validate([
            'ordem' => 'required',
            'notafiscal' => 'required',
            'volumes_pedido' => 'required',
            'filial' => 'required'
        ]);
        $ret = IntegracaoSparkRetorno::imprimirEtiqueta($request->ordem, $request->notafiscal, $request->volumes_pedido, $request->filial);
        return resposta(null, $ret['erro'], $ret['mensagem'], $ret['erro'] ? 204 : 200);
    }

    public function gerarNF(Request $request) {
        $request->validate([
            '*.filial' => 'required',
            '*.pedido' => 'required',
            '*.ordem' => 'required'
        ]);
        $dados = $request->all();
        $retornos = collect();
        foreach ($dados as $nota) {
            //Valida Ordem na Spark
            if ($ordemSpk = CustomerOrder::where('externalnumber', $nota['ordem'])->first()) {
                if ($ordemSpk->state == 800) {
                    $retornos->push(['erro' => true, 'mensagem' => 'Pedido ' . $nota['pedido'] . ' cancelada na SPARK ']);
                }
                $ret = (new PedidosJob('fat_pedido', $nota))->handle();
            } else {
                $retornos->push(['erro' => true, 'mensagem' => 'Pedido ' . $nota['pedido'] . ' não encontrada no SPARK ']);
            }
        }
        return resposta($retornos, false, 'Lote encaminhado para faturamento!');
    }

    public function mensagemExpedicao(Request $request) {
        $request->validate([
            'notafiscal' => 'required',
            'mensagem' => 'required'
        ]);

        $nota = SF2::where(['F2_FILIAL' => '0101', 'F2_DOC' => $request->notafiscal])->first();
        if (!$nota) {
            return resposta([], true, 'Nota Fiscal não encontrada!');
        }

        IntegracaoSparkRetorno::where('notafiscal', $request->notafiscal)->update([
            'mensagem' => $request->mensagem
        ]);

        return resposta([], false, 'Mensagem expedição salva com sucesso!');
    }
}
