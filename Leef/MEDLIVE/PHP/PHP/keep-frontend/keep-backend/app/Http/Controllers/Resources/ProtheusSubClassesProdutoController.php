<?php

namespace App\Http\Controllers\Resources;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

use App\Models\Protheus\SZ5;

class ProtheusSubClassesProdutoController extends ResourceController {
    protected $model = SZ5::class;
}
