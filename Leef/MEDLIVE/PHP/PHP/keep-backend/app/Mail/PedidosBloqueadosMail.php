<?php

namespace App\Mail;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Mail\Mailable;
use Illuminate\Queue\SerializesModels;

class PedidosBloqueadosMail extends Mailable
{
    use Queueable, SerializesModels;

    private $pedidos;
    /**
     * Create a new message instance.
     *
     * @return void
     */
    public function __construct($pedidos) {
        $this->pedidos = $pedidos;
    }

    /**
     * Build the message.
     *
     * @return $this
     */
    public function build() {
        return $this->view('mails.integracoes.pedidos_bloqueados')
            ->subject("---> Pedidos bloqueados <---")
            ->with([
                'pedidos' => $this->pedidos
            ]);
    }
}
