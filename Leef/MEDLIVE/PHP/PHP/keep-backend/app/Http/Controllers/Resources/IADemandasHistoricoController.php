<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;

use App\Models\IA\Demandas\DemandaHistorico;

class IADemandasHistoricoController extends ResourceController {
    protected $model = DemandaHistorico::class;
}
