<?php

namespace App\Http\Controllers\Resources;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

use App\Models\Protheus\SE1;

class ProtheusTituloRecController extends ResourceController {
    protected $model = SE1::class;
}
