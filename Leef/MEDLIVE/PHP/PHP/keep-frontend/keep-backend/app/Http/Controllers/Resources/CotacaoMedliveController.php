<?php

namespace App\Http\Controllers\Resources;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

use App\Models\CotacaoMedlive;

class CotacaoMedliveController extends ResourceController {
    protected $model = CotacaoMedlive::class;
}
