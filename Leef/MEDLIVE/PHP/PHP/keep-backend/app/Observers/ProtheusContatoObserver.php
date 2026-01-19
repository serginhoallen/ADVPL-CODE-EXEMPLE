<?php

namespace App\Observers;

use App\Models\Protheus\SU5;
use App\Models\Protheus\AC8;
use Log;

class ProtheusContatoObserver
{
    // public function creating(SU5 $contato) {
    //     $ultCodProtheus = SU5::proxCod();    

    //     $contato->U5_MSBLQL = '2';
    //     $contato->U5_CODUSR = '000000';
    //     $contato->U5_SOLICTE = '2';
    //     $contato->U5_ATIVO = '1';
    //     $contato->U5_CODCONT = $ultCodProtheus;

    //     Log::error($contato->toJson());
    // }

    /**
     * Handle the s u5 "created" event.
     *
     * @param  \App\Models\Protheus\SU5  $sU5
     * @return void
     */
    public function created(SU5 $contato) {
        AC8::create([
            'AC8_FILIAL' => '01',
            'AC8_FILENT' => '01',
            'AC8_ENTIDA' => 'SA1',
            'AC8_CODENT' => "{$contato->U5_CLIENTE} {$contato->U5_LOJA}",
            'AC8_CODCON' => $contato->U5_CODCONT
        ]);
    }
    
}
