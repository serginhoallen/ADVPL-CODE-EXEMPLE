<?php

namespace App\Http\Controllers\Resources;

use App\Models\IA\Produto;

class IAProdutosController extends ResourceController {
    protected $model = Produto::class;
}
