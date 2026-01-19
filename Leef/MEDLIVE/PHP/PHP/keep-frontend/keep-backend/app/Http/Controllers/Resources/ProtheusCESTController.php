<?php

namespace App\Http\Controllers\Resources;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

use App\Models\Protheus\F0G;

class ProtheusCESTController extends ResourceController {
    protected $model = F0G::class;
}
