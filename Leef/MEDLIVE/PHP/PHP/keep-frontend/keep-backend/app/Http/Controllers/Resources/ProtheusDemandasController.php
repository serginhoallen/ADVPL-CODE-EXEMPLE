<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

use App\Models\Protheus\SB2;

class ProtheusDemandasController extends ResourceController {
    protected $model = SB2::class;

    public function index(Request $request) {
        $query = $this->applyParameters($request);

        if ($request->boolean('saldo', false)) {
            $query->where('B2_QATU', '>', 0);
        }

        if ($request->boolean('abrirlote')) {
            $query->abrirLote();
        }

        $resource = $this->fireQuery($request, $query)->toArray();

        if ($request->boolean('somatorios', false)) {
            $query->getQuery()->columns = [];
            $query->getQuery()->orders = null;
            $query->getQuery()->limit = null;
            $query->getQuery()->offset = null;
            if ($request->boolean('abrirlote')) {
                $query->select([DB::raw('SUM(B8_SALDO) AS saldo')]);
            } else {
                $query->select([DB::raw('SUM(B2_QATU) AS saldo')]);
            }
            $summaries = $query->get()[0];
            $resource['saldo'] = floatval($summaries->saldo);
        }

        return resposta($resource);
    }
}
