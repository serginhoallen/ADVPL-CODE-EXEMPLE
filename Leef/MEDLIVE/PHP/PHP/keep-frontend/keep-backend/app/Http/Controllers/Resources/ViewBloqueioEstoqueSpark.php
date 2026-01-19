<?php

namespace App\Http\Controllers\Resources;
use DB;
use Illuminate\Http\Request;
use App\Models\Spark\StockUnit;

class ViewBloqueioEstoqueSpark extends ResourceController {
    protected $is_view = true;
    protected $colunas = ['additionalcontent','entity_lock','armazenamento','criacao_aviso','advicestate','advicenumber','codproduto','produto','lote','nota','chavenf','quantidade','situacao','storagelocation'];
    
    public function index(Request $request){
        $query = DB::connection('spark')->table('vw_estoques_bloqueados');
        $query = $this->applyParameters($request, $query);
        return resposta($this->fireQuery($request, $query));
    }

    public function itensBloqueados(Request $request) {
        $request->validate([
            'chave' => 'required'
        ]);
        $result = DB::connection('spark')->select(DB::raw("
            select ms.additionalcontent, ms.created as entrada, mi.item_nr as codigo, mi.name as produto, ml.name as lote, ms.entity_lock as bloqueio, ms.amount as quantidade
            from los_avisreq la2 
            join los_grrposition lg on lg.relatedadvice_id = la2.id 
            join mywms_stockunit ms on ms.id = coalesce(lg.stockunit_id, cast(lg.stockunitstr as int))
            left join mywms_itemdata mi on mi.id = ms.itemdata_id 
            left join mywms_lot ml on ml.id = ms.lot_id 
            where la2.externalid in (
                '{$request->chave}'
            )
        "));
        return resposta($result);
    }

    public function desbloquear(Request $request) {
        $request->validate([
            'chave' => 'required'
        ]);
        $registros = DB::connection('spark')->select(DB::raw("
            select ms.id
            from los_avisreq la2 
            join los_grrposition lg on lg.relatedadvice_id = la2.id 
            join mywms_stockunit ms on ms.id = coalesce(lg.stockunit_id, cast(lg.stockunitstr as int))
            where ms.entity_lock = 1 and la2.externalid in (
                '{$request->chave}'
            )
        "));

        StockUnit::whereIn('id', collect($registros)->pluck('id'))->update(['entity_lock' => 0]);
        return resposta($registros);
    }
}


