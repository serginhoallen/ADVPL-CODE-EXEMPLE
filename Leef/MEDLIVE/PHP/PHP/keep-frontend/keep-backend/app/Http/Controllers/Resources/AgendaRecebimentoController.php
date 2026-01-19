<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;
use DB;

use App\Models\AgendaRecebimento;

class AgendaRecebimentoController extends ResourceController {
    protected $model = AgendaRecebimento::class;

    public function index(Request $request) {
        $query = $this->applyParameters($request);

        if ($request->boolean('naoagendados')) {
            $query->whereNull('data_prevista')->where('status_code', 'N');
        }

        $resource = $this->fireQuery($request, $query)->toArray();

        if ($request->page == 1) {
            $query->getQuery()->columns = [];
            $query->orders = [];
            $query->join('PROTHEUS11_PRODUCAO.dbo.SF1010', 'R_E_C_N_O_', 'recno_sf1');
            $query->selectRaw("SUM(F1_VOLUME1) AS totalvolumes");
            $summaries = $query->get()[0];
            $resource['totalvolumes'] = floatval($summaries->totalvolumes);
        }

        return resposta($resource);
    }

    public function produtos(Request $request) {
        $request->validate([
            'chave' => 'required'
        ]);
        $chave = $request->chave;
        $query = "
                select 
                t.codigo,
                t.descricao,
                t.lote,
                t.qtd_notificada,
                t.advicestate as situacao,
                coalesce(
                    (select sum(amount) from los_grrposition lg where lg.entity_lock = 0 and lg.lot = t.lote and lg.relatedadvice_id in (select id from los_avisreq la2 where la2.externalid = '$chave' and la2.entity_lock = 0)),
                    t.receiptamount
                ) as qtd_recebida
            from (
                select
                    mi.item_nr as codigo,
                    mi.descr as descricao,
                    ml.name as lote,
                    la.advicestate,
                    sum(la.notifiedamount) as qtd_notificada,
                    sum(la.receiptamount) as receiptamount 
                from los_avisreq as la
                join mywms_itemdata as mi on mi.id = la.itemdata_id
                left join mywms_lot as ml on ml.id = la.lot_id
                where la.externalid = '$chave' and la.entity_lock = 0 
                group by 1,2,3,4
            ) t
        ";
        $produtos = DB::connection('spark')->select(DB::raw($query));
        return resposta($produtos);
    }

    public function store(Request $request) {
        $request->validate([
            'data_prevista' => 'required|date',
            'recno_sf1' => 'required'
        ]);

        if (is_array($request->recno_sf1)) {
            DB::beginTransaction();
            $registrados = [];
            foreach ($request->recno_sf1 as $recno_sf1) {
                AgendaRecebimento::where('recno_sf1', $recno_sf1)->delete();
                $agendamento = AgendaRecebimento::create([
                    'recno_sf1' => $recno_sf1,
                    'data_prevista' => $request->data_prevista,
                    'observacoes' => $request->get('observacoes', null),
                    'transportadora' => $request->get('transportadora', null)
                ]);
                if (!$agendamento) {
                    DB::rollBack();
                    return resposta($model, true, 'Erro na criação'); 
                } else {
                    array_push($registrados, $agendamento);
                }
            }
            DB::commit();
            return resposta($registrados, false, 'Criado com sucesso', 201);
        } else {
            $model = AgendaRecebimento::create($request->all());
            if ($model) {
                return resposta($model, false, 'Criado com sucesso', 201);
            } else {
                return resposta($model, true, 'Erro na criação'); 
            }
        }
    }
}
