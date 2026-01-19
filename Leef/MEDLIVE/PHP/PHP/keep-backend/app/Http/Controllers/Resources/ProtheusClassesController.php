<?php

namespace App\Http\Controllers\Resources;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

use App\Models\Protheus\SBM;

class ProtheusClassesController extends ResourceController {
    protected $model = SBM::class;
}
