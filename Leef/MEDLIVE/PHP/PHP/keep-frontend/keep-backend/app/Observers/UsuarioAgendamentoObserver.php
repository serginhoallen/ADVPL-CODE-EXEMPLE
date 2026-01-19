<?php

namespace App\Observers;

use App\Models\UsuarioAgendamento;
use App\Models\ProspeccaoInteracao;
use App\Models\Protheus\SUS;
use App\Models\Protheus\SA1;
use App\Models\IA\InteracaoCliente;
use App\Models\IA\Cliente;


class UsuarioAgendamentoObserver
{
    /**
     * Handle the usuario agendamento "created" event.
     *
     * @param  \App\Models\UsuarioAgendamento  $usuarioAgendamento
     * @return void
     */
    public function created(UsuarioAgendamento $usuarioAgendamento) {
        $usuario = auth()->user();
        if ($usuarioAgendamento->tipo_agendamento == 'V') {
            if ($usuarioAgendamento->recno_sus) {
                $sus = SUS::find($usuarioAgendamento->recno_sus);
                ProspeccaoInteracao::create([
                    'datahora' => date('Y-m-d H:i:s'),
                    'interacao' => 'Agendada visita para o dia/hora: ' . date('d/m/Y H:i:s', strtotime($usuarioAgendamento->inicio)),
                    'idprospect' => $usuarioAgendamento->recno_sus,
                    'idusuario' => $usuario->idusuario,
                    'usuario' => $usuario->nome,
                    'tipo' => 'Ativo',
                    'origem' => 'Agendamento',
                    'contato_cargo' => $usuarioAgendamento->cargo,
                    'contato_nome' => $usuarioAgendamento->nome
                ]);
            } else if ($usuarioAgendamento->recno_sa1) {
                $sa1 = SA1::find($usuarioAgendamento->recno_sa1);
                $cliente = Cliente::updateOrCreate(['codigo' => $sa1->A1_COD, 'loja' => $sa1->A1_LOJA], ['nome' => $sa1->A1_NOME, 'telefone' => $sa1->A1_TEL, 'contato' => $sa1->A1_CONTATO]);
                InteracaoCliente::create([
                    'idcliente' => $cliente->idcliente,
                    'descricao' => 'Agendada visita para o dia/hora: ' . date('d/m/Y H:i:s', strtotime($usuarioAgendamento->inicio)),
                    'status' => 'O',
                    'acao' => 'C'
                ]);
            }
        }
    }

    /**
     * Handle the usuario agendamento "updated" event.
     *
     * @param  \App\Models\UsuarioAgendamento  $usuarioAgendamento
     * @return void
     */
    public function updated(UsuarioAgendamento $usuarioAgendamento) {
        $usuario = auth()->user();
        if ($usuarioAgendamento->tipo_agendamento == 'V' && $usuarioAgendamento->finalizado) {
            if ($usuarioAgendamento->recno_sus) {
                $sus = SUS::find($usuarioAgendamento->recno_sus);
                ProspeccaoInteracao::create([
                    'datahora' => date('Y-m-d H:i:s'),
                    'interacao' => $usuarioAgendamento->conclusao,
                    'idprospect' => $usuarioAgendamento->recno_sus,
                    'idusuario' => $usuario->idusuario,
                    'usuario' => $usuario->nome,
                    'tipo' => 'Visita',
                    'origem' => 'Agendamento',
                    'contato_cargo' => $usuarioAgendamento->cargo,
                    'contato_nome' => $usuarioAgendamento->nome
                ]);
            } else if ($usuarioAgendamento->recno_sa1) {
                $sa1 = SA1::find($usuarioAgendamento->recno_sa1);
                $cliente = Cliente::updateOrCreate(['codigo' => $sa1->A1_COD, 'loja' => $sa1->A1_LOJA], ['nome' => $sa1->A1_NOME, 'telefone' => $sa1->A1_TEL, 'contato' => $sa1->A1_CONTATO]);
                InteracaoCliente::create([
                    'idcliente' => $cliente->idcliente,
                    'descricao' => $usuarioAgendamento->conclusao,
                    'status' => 'O',
                    'acao' => 'C'
                ]);
            }
        }
    }

    /**
     * Handle the User "deleted" event.
     *
     * @param  \App\User  $user
     * @return void
     */
    public function deleted(UsuarioAgendamento $usuarioAgendamento) {
        $usuario = auth()->user();
        if ($usuarioAgendamento->tipo_agendamento == 'V') {
            if ($usuarioAgendamento->recno_sus) {
                ProspeccaoInteracao::where([
                    'idusuario' => $usuario->idusuario, 
                    'idprospect' => $usuarioAgendamento->recno_sus, 
                    'interacao' => 'Agendada visita com para o dia/hora: ' . date('d/m/Y H:i:s', strtotime($usuarioAgendamento->inicio))
                ])->delete();
            } else if ($usuarioAgendamento->recno_sa1) {
                $sa1 = SA1::find($usuarioAgendamento->recno_sa1);
                $cliente = Cliente::firstOrCreate(['codigo' => $sa1->A1_COD, 'loja' => $sa1->A1_LOJA], ['nome' => $sa1->A1_NOME, 'telefone' => $sa1->A1_TEL, 'contato' => $sa1->A1_CONTATO]);
                InteracaoCliente::where([
                    'idcliente' => $cliente->idcliente,
                    'descricao' => 'Agendada visita para o dia/hora: ' . date('d/m/Y H:i:s', strtotime($usuarioAgendamento->inicio)),
                    'status' => 'O',
                    'acao' => 'C'
                ]);
            }
        }
    }
}
