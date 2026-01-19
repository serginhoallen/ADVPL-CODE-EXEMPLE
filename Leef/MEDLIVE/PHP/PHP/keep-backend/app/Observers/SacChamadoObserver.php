<?php

namespace App\Observers;

use App\Models\SAC\ChamadoSac;
use App\Models\SAC\InteracaoSac;
use App\Models\Protheus\SU5;
use App\Models\Protheus\SB1;

class SacChamadoObserver
{
    /**
     * Handle the usuario agendamento "created" event.
     *
     * @param  \App\Models\SAC\ChamadoSac  $usuarioAgendamento
     * @return void
     */
    public function created(ChamadoSac $chamadoSac) {
        $usuario = auth()->user();
        InteracaoSac::create([
            'idusuario' => $usuario->idusuario,
            'descricao' => 'Solicitação aberta.',
            'idsac' => $chamadoSac->idsac,
            'tipo' => 'Abertura'
        ]);                    
    }

    public function deleted(ChamadoSac $chamadoSac) {
        InteracaoSac::where(['idsac' => $chamadoSac->idsac])->delete();        
    }

    public function creating(ChamadoSac $chamadoSac) {
        $chamadoSac->status = 'Novo';               
    }
}
