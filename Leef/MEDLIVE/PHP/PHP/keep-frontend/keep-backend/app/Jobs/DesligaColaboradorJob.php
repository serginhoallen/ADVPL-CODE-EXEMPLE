<?php

namespace App\Jobs;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use Mail;

use App\Models\Protheus;
use App\Mail\UsuarioDesligadoMail;

class DesligaColaboradorJob implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    /**
     * Create a new job instance.
     *
     * @return void
     */
    public function __construct()
    {
        //
    }

    /**
     * Execute the job.
     *
     * @return void
     */
    public function handle() {
        //Busca demitidos hoje
        $usuarios = Protheus\SRA::whereDate('RA_DEMISSA', date('Ymd'))->get();
        foreach ($usuarios as $usuario) {
            //Bloqueia AD e PFSense
            $bloqueios = $usuario->bloquearColaborador();
            //Solicita cancelamento de conta Bionexo
            $message = (new UsuarioDesligadoMail($usuario, $bloqueios))->onQueue('deslig_colaborador');
            Mail::to('ti@medlive.com.br')
                ->queue($message);
            }
    }
}
