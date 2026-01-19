<?php

namespace App\Http\Controllers\Resources;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

use App\Models\Protheus\SA1;

class ProtheusClienteController extends ResourceController {
    protected $model = SA1::class;
}
