<?php

namespace App\Http\Controllers\Resources;

use App\Models\Datasus\TipoLeito;

class DatasusTipoLeitoController extends ResourceController {
    protected $model = TipoLeito::class;
}
