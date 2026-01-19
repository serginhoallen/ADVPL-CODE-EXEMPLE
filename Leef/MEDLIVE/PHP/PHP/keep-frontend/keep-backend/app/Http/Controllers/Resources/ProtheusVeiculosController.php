<?php

namespace App\Http\Controllers\Resources;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

use App\Models\Protheus\DA3;

class ProtheusVeiculosController extends ResourceController {
    protected $model = DA3::class;
}
