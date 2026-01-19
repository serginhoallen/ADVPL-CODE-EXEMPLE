<?php

namespace App\Http\Controllers\Resources;

use App\Http\Controllers\Controller;

use App\Models\Protheus\SEE;

class ProtheusContasBancariasController extends ResourceController {
    protected $model = SEE::class;
}
