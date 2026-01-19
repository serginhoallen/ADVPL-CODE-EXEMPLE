<?php

namespace App\Observers;

use App\Models\FichaCliente;
use App\Models\FichaClienteTracker;
use App\Jobs\Protheus\ClientesJob;
use App\Models\Protheus\SA1;
use App\Models\WSProtheusLog;
use App\Mail\FichaClienteMail;
use Mail;

class FichaClienteObserver {
    public function created(FichaCliente $ficha) {
        $usuario = auth()->user();
        FichaClienteTracker::create([
            'idficha' => $ficha->idficha,
            'idusuario' => $usuario->idusuario,
            'acao' => 'Solicitado Cadastro de Cliente'
        ]);
        //Envia Email informando que possui ficha para liberar cadastro
        $message = (new FichaClienteMail('C', $ficha))->onQueue('emails');
        Mail::to('ti@medlive.com.br')->cc($ficha->usuario->email)->queue($message);
    }

    public function creating(FichaCliente $ficha) {
        $usuario = auth()->user();
        $ficha->idusuario = $usuario->idusuario;
    }

    public function updated(FichaCliente $ficha) {
        $recusado = false;
        $trackers = [];
        if ($aux = $ficha->isDirty('liber_cadastro')) {
            if ($ficha->liber_cadastro == 'S'){
                array_push($trackers, 'Liberação de Cadastro de Cliente');
            } else if ($ficha->liber_cadastro == 'N') {
                $recusado = true;
                array_push($trackers, 'Recusa de Cadastro de Cliente');
            }
        }
        if ($aux = $ficha->isDirty('liber_comercial')) {
            if ($ficha->liber_comercial == 'S'){
                array_push($trackers, 'Liberação Comercial de Cliente');
            } else if ($ficha->liber_comercial == 'N') {
                $recusado = true;
                array_push($trackers, 'Recusa Comercial de Cliente');
            }
        }
        if ($aux = $ficha->isDirty('liber_tecnica')) {
            if ($ficha->liber_tecnica == 'S'){
                array_push($trackers, 'Liberação Técnica de Cliente');
            } else if ($ficha->liber_tecnica == 'N') {
                $recusado = true;
                array_push($trackers, 'Recusa Técnica de Cliente');
            }
        }
        if ($aux = $ficha->isDirty('liber_financeira')) {
            if ($ficha->liber_financeira == 'S'){
                array_push($trackers, 'Liberação Financeira de Cliente');
            } else if ($ficha->liber_financeira == 'N') {
                $recusado = true;
                array_push($trackers, 'Recusa Financeira de Cliente');
            }
        }
        if ($aux = $ficha->isDirty('liber_fiscal')) {
            if ($ficha->liber_fiscal == 'S'){
                array_push($trackers, 'Liberação Fiscal de Cliente');
            } else if ($ficha->liber_fiscal == 'N') {
                $recusado = true;
                array_push($trackers, 'Recusa Fiscal de Cliente');
            }
        }
        foreach ($trackers as $track) {
            FichaClienteTracker::create([
                'idficha' => $ficha->idficha,
                'idusuario' => auth()->user()->idusuario,
                'acao' => $track
            ]);
        }
        //Se a ficha estiver totalmente liberada solicita ExecAuto de cadastro do cliente
        if (!$ficha->codigo_protheus && $ficha->liber_comercial && $ficha->liber_tecnica && $ficha->liber_financeira && $ficha->liber_fiscal && $ficha->liber_cadastro) {
            //Se está com todas liberações
            if ($ficha->liber_comercial == 'S' && $ficha->liber_tecnica == 'S' && $ficha->liber_financeira == 'S' && $ficha->liber_fiscal == 'S' && $ficha->liber_cadastro == 'S') {
                $log = WSProtheusLog::create([
                    'operacao' => 'inclusao_cliente_ficha',
                    'parametros' => json_encode($ficha->idficha),
                    'dataini' => date('Y-m-d H:i:s'),
                    'chave' => $ficha->codigo_protheus
                ]);
                ClientesJob::dispatch('inclusao_cliente_ficha', $ficha, $log)->onQueue('ws_protheus');
                // (new ClientesJob('inclusao_cliente_ficha', $ficha, $log))->handle();
                FichaClienteTracker::create([
                    'idficha' => $ficha->idficha,
                    'idusuario' => auth()->user()->idusuario,
                    'acao' => 'Ficha encaminhada para o Protheus'
                ]);
            } else {
                $message = (new FichaClienteMail('R', $ficha))->onQueue('emails');
                Mail::to($ficha->usuario->email)->queue($message);
            }
        } else if ($recusado) {
            $message = (new FichaClienteMail('R', $ficha))->onQueue('emails');
            Mail::to($ficha->usuario->email)->queue($message);
        }
    }

}
