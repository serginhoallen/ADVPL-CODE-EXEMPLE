<?php

namespace App\Observers;

use App\Models\AgendaRecebimento;
use App\Models\AgendaRecebimentoTracker;

class AgendaRecebimentoObserver
{
    
    public function creating(AgendaRecebimento $agendaRecebimento) {
        $agendaRecebimento->status_code = 'A';
        $agendaRecebimento->status = 'Agendado';
    }

    public function updating(AgendaRecebimento $agendaRecebimento) {
        if ($agendaRecebimento->status_code == 'R') {
            $agendaRecebimento->status = 'Recebido';
        }
        if ($agendaRecebimento->status_code == 'N' && $agendaRecebimento->isDirty('data_prevista') && $agendaRecebimento->data_prevista) {
            $agendaRecebimento->status_code = 'A';
            $agendaRecebimento->status = 'Agendado';
        }
        if ($agendaRecebimento->status_code == 'A') {
            $agendaRecebimento->status = 'Agendado';
        }
    }
    
    /**
     * Handle the agenda recebimento "created" event.
     *
     * @param  \App\Models\AgendaRecebimento  $agendaRecebimento
     * @return void
     */
    public function created(AgendaRecebimento $agendaRecebimento) {
        AgendaRecebimentoTracker::create([
            'idagendamento' => $agendaRecebimento->idagendamento,
            'idusuario' => auth()->user()->idusuario,
            'acao' => 'Registrado'
        ]);
    }

    /**
     * Handle the agenda recebimento "updated" event.
     *
     * @param  \App\Models\AgendaRecebimento  $agendaRecebimento
     * @return void
     */
    public function updated(AgendaRecebimento $agendaRecebimento) {
        $acao = [];
        if ($agendaRecebimento->isDirty('status_code')) {
            switch ($agendaRecebimento->status_code) {
                case 'R': $acao[] = 'Alteração de status (Recebido)'; break;
                case 'A': $acao[] = 'Alteração de status (Agendado)'; break;
            }
        }
        if ($agendaRecebimento->isDirty('recno_sf1')) {
            $acao[] = 'Alterada NF Vinculada (' . strval($agendaRecebimento->recno_sf1) . ')';
        }
        if (strtotime($agendaRecebimento->getOriginal()['data_prevista']) != strtotime($agendaRecebimento->data_prevista)) {
            $acao[] = 'Alterada Data Prevista (' . strval($agendaRecebimento->data_prevista) . ')';
        }
        foreach ($acao as $a) {
            AgendaRecebimentoTracker::create([
                'idagendamento' => $agendaRecebimento->idagendamento,
                'idusuario' => auth()->user()->idusuario,
                'acao' => $a
            ]);
        }
    }

    /**
     * Handle the agenda recebimento "deleted" event.
     *
     * @param  \App\Models\AgendaRecebimento  $agendaRecebimento
     * @return void
     */
    public function deleted(AgendaRecebimento $agendaRecebimento) {
        AgendaRecebimentoTracker::create([
            'idagendamento' => $agendaRecebimento->idagendamento,
            'idusuario' => auth()->user()->idusuario,
            'acao' => 'Excluido'
        ]);
    }
}
