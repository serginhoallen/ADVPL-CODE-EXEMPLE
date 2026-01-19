<?php

namespace App\Models\Spark;

use Illuminate\Database\Eloquent\Model;
use Carbon\Carbon;
use DB;
use Illuminate\Support\Str;

class ItemData extends Model {
    protected $fillable = [ 'additionalcontent','created','entity_lock','modified','version','advicemandatory','depth','descr','height','lotmandatory','lotsubstitutiontype','name','item_nr','receivemorethanadviced','rest_usage_gi','safetystock','scale','serialrectype','tradegroup','volume','weight','width','client_id','defultype_id','handlingunit_id','zone_id' ];
    protected $table = 'mywms_itemdata';
    protected $connection = 'spark';
    public $timestamps = false;

    public static function montarKardex($produto, $data, $lote = null, $datafim = null) {
        if (!$datafim) $datafim = Carbon::now()->format('Y-m-d');
        $dataini = Carbon::create($data);
        $datafim = $datafim ? Carbon::create($datafim) : Carbon::createFromFormat('Y-m-d', date());

        $query = StockRecord::where('itemdata', $produto)
            ->leftJoin('mywms_unitload', 'labelid', 'fromunitload') 
            ->leftJoin('los_pickingorder', 'los_pickingorder.number', DB::raw('substring(activitycode, 6)'))
            ->leftJoin('los_customerorder', 'los_customerorder.number', 'los_pickingorder.customerordernumber')
            ->leftJoin('los_goodsreceipt', 'los_goodsreceipt.gr_number', DB::raw('substring(activitycode, 1, 9)'))
            ->select('los_stockrecord.*')
            ->addSelect(DB::raw("case when mywms_unitload.entity_lock = '405' and (activitycode like 'PICK PICK%' or activitycode like 'IMAN %') then true else false end as pickingunitload"))
            ->addSelect(DB::raw("substring(coalesce(los_customerorder.externalid, los_goodsreceipt.referenceno) , 26, 9) as doc"))
            ->orderBy('los_stockrecord.id');
        if ($lote) $query->where('lot', $lote);
        $records = $query->get();

        $saldos = [];
        $movimentos = collect();
        $kardex = collect();
        foreach ($records as $key => $record) {
            $saldoAnt = collect($saldos)->sum(function($s) { 
                return !$s['picking'] ? $s['saldo'] : 0; 
            });

            if (!array_key_exists($record->fromunitload, $saldos)) $saldos[$record->fromunitload] = ['picking' => $record->pickingunitload, 'saldo' => 0];
            if (!array_key_exists($record->tounitload, $saldos)) $saldos[$record->tounitload] = ['picking' => $record->pickingunitload, 'saldo' => 0];
            if ($record->fromunitload != $record->tounitload) {
                if ($record->type == 'STOCK_TRANSFERRED') {
                    $saldos[$record->fromunitload]['saldo'] += $record->amountstock*-1;
                    $saldos[$record->tounitload]['saldo'] += $record->amountstock;
                } else {
                    $saldos[$record->fromunitload]['saldo'] += $record->amount*-1;
                    $saldos[$record->tounitload]['saldo'] += $record->amount;
                }
            } else {
                if ($record->type == 'STOCK_TRANSFERRED') {
                    $saldos[$record->tounitload]['saldo'] += $record->amountstock;
                } else if ($record->type == 'STOCK_COUNTED') {
                    $saldos[$record->fromunitload]['saldo'] = $record->amountstock;
                } else {
                    $saldos[$record->tounitload]['saldo'] += $record->amount;
                }
            }

            if ($record->amount != 0 && !$record->pickingunitload) {
                $created = Carbon::create(substr($record->created, 0, 10));
                if (!$created->between($dataini, $datafim)) continue;
                if ($kardex->count() == 0) {
                    $kardex->push([
                        'data' => $dataini,
                        'lote' => $record->lot,
                        'operacao' => 'Saldo Inicial',
                        'documento' => '',
                        'numseq' => '',
                        'usuario' => '',
                        'quantidade' => 0,
                        'validade' => '',
                        'saldo' => $saldoAnt
                    ]);
                }
                if (Str::contains($record->activitycode, 'IMAN ')) {
                    $operacao = 'Inventário';
                } else if (Str::contains($record->activitycode, 'PICK PICK ')) {
                    $operacao = 'Saída';
                } else if (Str::contains($record->activitycode, 'WE ')) {
                    $operacao = 'Entrada';
                } else {
                    $operacao = 'Outros';
                }
                $documento = '';
                $kardex->push([
                    'data' => $record->created,
                    'lote' => $record->lot,
                    'operacao' => $operacao,
                    'documento' => $record->doc,
                    'numseq' => $record->activitycode,
                    'usuario' => $record->operator,
                    'quantidade' => intval($record->amount),
                    'validade' => $record->lote->bestbeforeend,
                    'saldo' => collect($saldos)->sum(function($s) { 
                        return !$s['picking'] ? $s['saldo'] : 0; 
                    })
                ]);
            }
        }

        return [ 
            'saldos' => $saldos,
            'kardex' => $kardex 
        ];

    }
}