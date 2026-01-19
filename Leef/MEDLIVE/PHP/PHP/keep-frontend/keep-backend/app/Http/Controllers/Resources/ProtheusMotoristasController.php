<?php

namespace App\Http\Controllers\Resources;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

use App\Models\Protheus\DA4;

class ProtheusMotoristasController extends ResourceController {
    protected $model = DA4::class;
}
