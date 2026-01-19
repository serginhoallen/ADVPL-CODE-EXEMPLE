<?php

namespace App\Mail;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Mail\Mailable;
use Illuminate\Queue\SerializesModels;

class UsuarioDesligadoMail extends Mailable
{
    use Queueable, SerializesModels;

    public $tries = 2;
    public $timeout = 30;

    private $colaborador;
    private $bloqueios;
    /**
     * Create a new message instance.
     *
     * @return void
     */
    public function __construct($colaborador, $bloqueios) {
        $this->colaborador = $colaborador;
        $this->bloqueios = $bloqueios;
    }

    /**
     * Build the message.
     *
     * @return $this
     */
    public function build()
    {
        return $this->view('mails.integracoes.usuario_desligado')
            ->subject("Desligamento de colaborador Medlive")
            ->with([
                'colaborador' => $this->colaborador,
                'bloqueios' => $this->bloqueios
            ]);
    }
}
