<?php

namespace App\Observers;

use App\Models\Tarefa;
use App\Models\SAC\ChamadoSac;
use App\Models\SAC\InteracaoSac;

class TarefaObserver
{
    /**
     * Handle the tarefa "created" event.
     *
     * @param  \App\Models\Tarefa  $tarefa
     * @return void
     */
    public function created(Tarefa $tarefa)
    {
        if($tarefa->tipo == 'SAC'){             
            $chamado = ChamadoSac::where('idsac','=', $tarefa->idorigem)->first();
            $chamado->status = 'Aguardando Tarefa';
            $chamado->save();
        }                   
    }

    /**
     * Handle the tarefa "updated" event.
     *
     * @param  \App\Models\Tarefa  $tarefa
     * @return void
     */
    public function updated(Tarefa $tarefa) {
        if ($tarefa->isDirty('data_fim') && $tarefa->tipo == 'SAC') {
            $chamado = ChamadoSac::where('idsac','=', $tarefa->idorigem)->whereHas('tarefas', function($q) {
                $q->whereNull('data_fim');
            })->first();
            if (!$chamado) {
                $chamado = ChamadoSac::where('idsac','=', $tarefa->idorigem)->first();
                $chamado->status = 'Aguardando Encerramento';
                $chamado->save();
            }
            //Registra Interação
            InteracaoSac::create([
                'idusuario' => auth()->user()->idusuario,
                'descricao' => 'Tarefa Finalizada: ' . $tarefa->descricao,
                'idsac' => $tarefa->idorigem,
                'tipo' => 'Andamento'
            ]);
        }
    }

    /**
     * Handle the tarefa "deleted" event.
     *
     * @param  \App\Models\Tarefa  $tarefa
     * @return void
     */
    public function deleted(Tarefa $tarefa) {
        if ($tarefa->tipo == 'SAC') {
            $chamado = ChamadoSac::where('idsac','=', $tarefa->idorigem)->whereHas('tarefas', function($q) {
                $q->whereNull('data_fim');
            })->first();
            if (!$chamado) {
                $chamado->status = 'Aguardando Encerramento';
                $chamado->save();
            }
        }
    }
}
