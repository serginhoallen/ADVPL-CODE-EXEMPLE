<?php

namespace App\Http\Controllers\Resources;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

use App\Models\Protheus\SAH;

class ProtheusUnidMedidaController extends ResourceController {
    protected $model = SAH::class;
}
