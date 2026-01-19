<?php

namespace App\Mail;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Mail\Mailable;
use Illuminate\Queue\SerializesModels;

class PedidoIncompletoMail extends Mailable
{
    use Queueable, SerializesModels;

    private $pedido;
    private $itens;

    /**
     * Create a new message instance.
     *
     * @return void
     */
    public function __construct($sc5, $itens) {
        $this->pedido = $sc5;
        $this->itens = $itens;
    }

    /**
     * Build the message.
     *
     * @return $this
     */
    public function build()
    {
        return $this->view('mails.spark.pedincompleto', ['pedido' => $this->pedido, 'itens' => $this->itens])
            ->subject("---> Pedido Incompleto <---");;
    }
}
