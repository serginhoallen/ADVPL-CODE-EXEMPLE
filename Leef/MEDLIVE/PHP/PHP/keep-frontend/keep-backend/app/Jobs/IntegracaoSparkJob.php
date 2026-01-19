<?php

namespace App\Jobs;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use DB;
use Cache;
use Carbon\Carbon;

use App\Models\IntegracaoSparkRetorno;
use App\Models\IntegracaoSpark;
use App\Models\Spark\CustomerOrder;
use App\Models\Spark\StockTakingRecord;
use App\Models\Protheus\SF2;
use App\Models\Protheus\SC9;
use App\Models\Protheus\SB8;
use App\Models\Protheus\SB1;
use App\Jobs\Protheus\PedidosJob;
use App\Models\BIGrafana;
use App\Models\BIDivergenciaLote;
use App\Models\Parametro;
use App\Models\Tarefa;

class IntegracaoSparkJob implements ShouldQueue {
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    private $acao;
    private $pedidos;
    private $ordem;
    /**
     * Create a new job instance.
     *
     * @return void
     */
    public function __construct($acao, $pedidos = [], $ordem = null)
    {
        $this->acao = $acao;
        $this->pedidos = $pedidos;
        $this->ordem = $ordem;
    }

    /**
     * Execute the job.
     *
     * @return void
     */
    public function handle() {
        switch ($this->acao) {
            case 'C': $this->coletar(); break;
            case 'S': $this->updSpark(); break;
            case 'A': $this->buscaChave(); break;
            case 'L': $this->limpeza(); break;
            case 'J': $this->limpezaSC9(); break;
            case 'F': $this->faturarPedidos(); break;
            case 'X': $this->everyXSeconds(); break;
            case 'P': $this->snapshotPosicaoOrdens(); $this->snapshotOperadores(); break;
            case 'I': $this->imprimirEtiqueta(); break;
            case 'V': $this->validarLotesPicking(); break;
            case 'Z': $this->solicitaVerificacaoInventario(); break;
        }
    }

    private function coletar() {
        $ordens = IntegracaoSparkRetorno::whereNull('upd_spark')->orWhere(function($q) {
            $q->whereNull('upd_spark');
            $q->whereNotNull('notafiscal');
        })->distinct()->select('ordem')->get();
        $itensSpk = DB::connection('spark')->table('los_customerorder as l')
            ->join('los_customerorderdetails as lc2', 'lc2.order_id', 'l.id')
            ->join('los_customerpos as lc', 'lc.order_id', 'l.id')
            ->join('los_pickingpos as lp', 'lp.customerorderposition_id', 'lc.id')
            ->join('mywms_itemdata as mi', 'mi.id', 'lc.itemdata_id')
            ->join('mywms_lot as ml', 'ml.id', 'lp.lotpicked_id')
            ->whereNull('l.externalid')->where('l.state', 700)->whereIn('lc.state', [600, 700])->where('lp.state', 600)->where('lp.entity_lock', 0)->where('lc.entity_lock', 0)
            ->whereRaw("l.created::date >= current_date - interval '15 day'")
            ->whereNotIn('l.externalnumber', $ordens)
            ->selectRaw('
                substring(l.externalnumber, 12, 6) as pedido,
                l.externalnumber as ordem, mi.item_nr as produto,
                min(substring(lc.additionalcontent, 7, 2)) as item,
                row_number() over (partition by l.externalnumber, mi.item_nr, min(substring(lc.additionalcontent, 7, 2))) as sequencia,
                ml.name as lote, ml.bestbeforeend as validade,
                sum(lp.amount) as quantidade,
                sum(lp.amountpicked) as quant_coletada,
                lc2.informedweight as peso_pedido,
                (
                    select max(spx.numberofpackages)
                    from los_customerorder lx
                    join los_customerorderdetails lc2x on lc2x.order_id = lx.id
                    join los_customerpos lcx on lcx.order_id = lx.id
                    join los_pickingpos lpx on lpx.customerorderposition_id = lcx.id
                    left join los_pickingorder lp2x on lp2x.id = lpx.pickingorder_id
                    left join los_pickingunitload lp3x on lp3x.pickingorder_id = lp2x.id
                    left join spk_pickingunitloadext spx on spx.pickingunitload_id = lp3x.id
                    where lx.id = l.id and spx.state = 200 and lpx.entity_lock = 0
                ) as volumes_pedido
            ')
            ->groupBy('l.id','l.externalnumber', 'mi.item_nr', 'ml.name', 'ml.bestbeforeend', 'lc2.informedweight')
            // ->where(DB::raw('substring(l.externalnumber, 12, 6)'),'311394')
            ->get();
        $array = collect();
        $itensSpk->map(function($i) use(&$array){
            //Busca Ultima Sequencia
            $ultSeq = SC9::where(['C9_FILIAL' => '0101', 'C9_PEDIDO' => $i->pedido, 'C9_PRODUTO' => $i->produto, 'C9_ITEM' => $i->item])->where('C9_NFISCAL', '<>', '')->max('C9_SEQUEN'); 
            //
            $array->push([
                'filial' => '0101',
                'pedido' => $i->pedido,
                'produto' => $i->produto,
                'item' => $i->item,
                'lote' => $i->lote,
                'sequencia' => str_pad((intval($ultSeq) + $i->sequencia), 2, '0', STR_PAD_LEFT),
                'qtd_coletada' => intval($i->quant_coletada),
                'ordem' => $i->ordem,
                'validade' => $i->validade,
                'volumes_pedido' => $i->volumes_pedido,
                'peso_pedido' => $i->peso_pedido
            ]);
        });

        $pedidos = $array->unique(function ($item) {
            return $item['filial'] . $item['pedido'] . $item['ordem'];
        });

        $partes = $array->chunk(30);
        foreach ($partes as $itens) {
            IntegracaoSparkRetorno::insert($itens->toArray());
        }
        //Encaminha para geração de DOC
        IntegracaoSparkJob::dispatch('F', $pedidos)->onQueue('fat_pedido');
        //Valida Lotes com o Protheus
        IntegracaoSparkJob::dispatch('V', $array)->onQueue('spark_validalote');
    }

    private function buscaChave() {
        $candidatos = IntegracaoSparkRetorno::whereNotNull('ret_protheus')->whereNotNull('notafiscal')->whereNull('chavenf')->get();
        foreach ($candidatos as $candidato) {
            $sf2 = SF2::where(['F2_FILIAL' => $candidato->filial, 'F2_DOC' => $candidato->notafiscal, 'F2_SERIE' => trim($candidato->serie) ])
                ->first(['F2_FILIAL','F2_DOC','F2_SERIE','F2_CHVNFE']);
            if ($sf2) {
                $candidato->chavenf = $sf2->F2_CHVNFE != '' ? $sf2->F2_CHVNFE : null;
                $candidato->save();
            }
        }
    }

    private function updSpark() {
        $pendentes = IntegracaoSparkRetorno::whereNull('upd_spark')->whereNotNull('ret_protheus')->whereNotNull('chavenf')->get()->groupBy('ordem');
        foreach ($pendentes as $ordem => $itens) {
            $chave = $itens[0]->chavenf;
            if ($order = CustomerOrder::where('state', 700)->where('externalnumber', $ordem)->first()) {
                $order->externalid = $chave;
                $order->save();
                $itens->each(function($item) { $item->update(['upd_spark' => date('Y-m-d H:i:s')]); });
            }
        }
    }

    /**
     * Retira da tabela ordens que foram cancelados no SPARK para que elas não fiquem pendentes de faturamento
     */
    private function limpeza() {
        $pendentes = IntegracaoSparkRetorno::whereNull(['notafiscal','serie'])->get()->groupBy('ordem');
        $canceladas = CustomerOrder::where('state', 800)->whereIn('externalnumber', $pendentes->keys()->all())->get();
        foreach ($canceladas as $custorder) {
            $ordem = substr($custorder->externalnumber, 4, 6);
            $pedido = substr($custorder->externalnumber, -6);
            IntegracaoSparkRetorno::where('ordem', $custorder->externalnumber)->delete();
        }
    }

    /**
     * Preenche nota fiscal caso a C9 ligada a ordem já possua NF (Rodar uma vez por dia)
     */
    private function limpezaSC9() {
        $pendentes = IntegracaoSparkRetorno::whereNull(['notafiscal','serie'])->get()->groupBy('ordem');
        foreach ($pendentes as $ordem => $itens) {
            $sc9 = SC9::where(['C9_CHVSPK' => $ordem])->get();
            if ($sc9->count() > 0) {
                $sc9 = $sc9->groupBy('C9_NFISCAL');
                if ($sc9->count() == 1) {
                    $nfiscal = $sc9->keys()->first();
                    $serie = 1;
                    IntegracaoSparkRetorno::where('ordem', $ordem)->update(['notafiscal' => $nfiscal, 'serie' => $serie, 'ret_protheus' => date('Y-m-d H:i:s'), 'mensagem' => 'Ajustado via limpeza automática']);
                }
            }
        }
    }

    /**
     * Realiza a execução da fila a cada 10 segundos
     */
    private function everyXSeconds() {
        //Considera 50 segundos para deixar 10 segundos de descanço para a fila
        $vezes = 5;
        for ($i=0; $i < $vezes; $i++) {
            IntegracaoSparkJob::dispatch('C')->onQueue('spark_coleta');
            sleep(10);
        }
    }

    /**
     * Solicita o faturamento de pedido via Fila
     */
    private function faturarPedidos() {
        foreach ($this->pedidos as $pedido) {
            if ($ordemSpk = CustomerOrder::where('externalnumber', $pedido['ordem'])->first()) {
                if ($ordemSpk->state == 700) {
                    PedidosJob::dispatch('fat_pedido', [
                        'filial' => $pedido['filial'],
                        'pedido' => $pedido['pedido'],
                        'ordem' => $pedido['ordem']
                    ])->onQueue('fat_pedido');
                }
            }
        }
    }

    private function snapshotPosicaoOrdens() {
        $dados = DB::connection('spark')->table('los_customerorder')
            ->join('los_customerpos', 'los_customerpos.order_id', 'los_customerorder.id')
            ->whereIn('los_customerorder.state', [300, 500, 600])
            ->selectRaw('los_customerorder.state, count(distinct los_customerpos.id) as total')
            ->groupBy('los_customerorder.state')
            ->get();
        foreach($dados as $dado) {
            switch ($dado->state) {
                case 300: $tipo = 'itens_nao_iniciados'; break;
                case 500: $tipo = 'itens_em_separacao'; break;
                case 600: $tipo = 'itens_em_conferencia'; break;
            }
            BIGrafana::create([
                'tipo' => $tipo,
                'valor' => $dado->total
            ]);
        }

        $dados = DB::connection('spark')->table('los_customerorder')
            ->join('los_customerpos', 'los_customerpos.order_id', 'los_customerorder.id')
            ->leftJoin('los_pickingpos', function($join) {
                $join->on('los_pickingpos.customerorderposition_id', 'los_customerpos.id');
                $join->on('los_pickingpos.state', '<', DB::raw(600));
                $join->on('los_pickingpos.entity_lock', DB::raw(0));
            })->where('los_customerorder.state', '<', DB::raw(600))
            ->whereRaw('cast(coalesce(los_pickingpos.modified, los_customerpos.modified) as date) = current_date')
            ->selectRaw("
                (count(distinct los_customerpos.id) - count(distinct los_pickingpos.id)) + count(distinct los_pickingpos.id) as apanhes_pendentes, 
                (select count ( * ) from bi_pickinglog bp where action = 'Picking Position Picked' and cast(modified as date) = current_date) as apanhes")
            ->get();
        $ultimos = BIGrafana::whereIn('tipo', ['apanhes','apanhes_pendentes'])->take(2)->orderByDesc('id')->get();
        if ($ultimos->count() == 0) {
            BIGrafana::create([ 'tipo' => 'apanhes', 'valor' => $dados[0]->apanhes ]);
            BIGrafana::create([ 'tipo' => 'apanhes_pendentes', 'valor' => $dados[0]->apanhes_pendentes ]);
        } 
        foreach ($ultimos as $ultimo) {
            BIGrafana::create([
                'tipo' => $ultimo->tipo,
                'valor' => $dados[0]->{$ultimo->tipo},
                'diferenca' => $dados[0]->{$ultimo->tipo} - $ultimo->valor
            ]);
        }

    }

    private function snapshotOperadores() {
        $dados = DB::connection('spark')->table('los_device')
            ->whereNotNull('operator_id')
            ->where('los_device.modified', '>=', DB::raw("los_device.modified - interval '30 minutes'"))
            ->selectRaw("count(distinct operator_id) as total, substring(currenttask, 0, strpos(currenttask, '.')) as task ")
            ->groupBy('task')
            ->get();
        foreach($dados as $dado) {
            if ($dado->task != '') {
                BIGrafana::create([
                    'tipo' => strtolower("operadores_{$dado->task}"),
                    'valor' => $dado->total
                ]);
            } 
        }
    }

    private function imprimirEtiqueta() {
        if ($dados = IntegracaoSparkRetorno::where('ordem', $this->ordem)->first() ) {
            IntegracaoSparkRetorno::imprimirEtiqueta($dados->ordem, $dados->notafiscal, $dados->volumes_pedido, $dados->filial);
            //Transmissão
            if (Parametro::getParametro('fat_transmissao_automatica')) {
                $ida =IntegracaoSpark::where(['filial' => $dados->filial, 'pedido' => $dados->pedido])->first();
                PedidosJob::dispatch('transmitir', [
                    'filial' => $dados->filial,
                    'doc' => $dados->notafiscal,
                    'cliente' => $ida->cliente,
                    'loja' => $ida->loja
                ])->onQueue('fat_pedido');
            }
        }
    }

    /**
     * Valida lotes de picking na Spark e cruza a informação com o Protheus
     * Caso lote não exista no Protheusregistra na tabela para BI.
     */
    private function validarLotesPicking() {
        foreach ($this->pedidos as $pedido) {
            $sb8 = SB8::where(['B8_FILIAL' => '0101', 'B8_PRODUTO' => $pedido['produto'], 'B8_LOTECTL' => $pedido['lote'], 'B8_LOCAL' => '01'])->select('R_E_C_N_O_')->first();
            if (!$sb8) {
                $sb1 = SB1::where(['B1_FILIAL' => '0101', 'B1_COD' => $pedido['produto']])->select('B1_FILIAL','B1_COD','B1_DESC')->first();
                BIDivergenciaLote::create(['cod_produto' => $pedido['produto'], 'desc_produto' => $sb1->B1_DESC, 'lote' => $pedido['lote'], 'ordem' => $pedido['ordem']]);
            }
        }
    }

    /**
     * Cria tarefas para verificar inventário no protheus quando é feito inventário na Spark
     */
    private function solicitaVerificacaoInventario() {
        //Busca ultima
        $ultima = Cache::get('ultima_verificacao_inventarios', Carbon::now()->subMinutes(5));
        $agora = Carbon::now();

        $records = StockTakingRecord::where('modified', '>=', $ultima)->where('state', 4)->get();
        
        foreach ($records as $item) {
            Tarefa::firstOrCreate([ 'idorigem' => $item->id ],[
                'idusuario' => 10119,
                'data_ini' => date('Y-m-d H:i:s'),
                'descricao' => "Inventário realizado no produto {$item->itemno} lote {$item->lotno} localizado no unitizador {$item->unitloadlabel}",
                'tipo' => 'INV_ESTOQUE_SPARK'
            ]);
        }

        Cache::put('ultima_verificacao_inventarios', $agora);
    }
}
