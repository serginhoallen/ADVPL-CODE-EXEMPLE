<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;
use App\Models\Protheus\SED;

class ProtheusNaturezaController extends ResourceController {
    protected $model = SED::class;

    public function descricao($idnatureza) {
        $descricao = SED::where('ED_CODIGO','=',$idnatureza)->first();

        return $descricao->ED_DESCRIC;
    }

}
