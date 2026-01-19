<?php

namespace App\Http\Controllers\Resources;

use App\Models\Datasus\Estabelecimento;

class DatasusEstabelecimentoController extends ResourceController {
    protected $model = Estabelecimento::class;
}
