<?php

namespace App\Http\Controllers\Resources;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

use App\Models\InteracaoPendContrato;

class InteracoesPendContratosController extends ResourceController {
    protected $model = InteracaoPendContrato::class;
}
