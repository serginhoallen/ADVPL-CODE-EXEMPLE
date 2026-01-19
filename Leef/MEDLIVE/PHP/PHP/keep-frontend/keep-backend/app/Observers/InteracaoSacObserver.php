<?php

namespace App\Observers;

use App\Models\SAC\ArquivoSac;
use App\Models\SAC\InteracaoSac;

class InteracaoSacObserver
{
    public function deleted(InteracaoSac $interacao) {
        ArquivoSac::where(['idinteracao' => $interacao->idinteracao])->delete();        
    }
}
