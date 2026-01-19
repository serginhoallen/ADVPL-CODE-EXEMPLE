<?php

namespace App\Mail;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Mail\Mailable;
use Illuminate\Queue\SerializesModels;

class FichaClienteMail extends Mailable
{
    use Queueable, SerializesModels;

    private $situacao;
    private $dados;
    /**
     * Create a new message instance.
     *
     * @return void
     */
    public function __construct($situacao, $dados) {
        $this->situacao = $situacao;
        $this->dados = $dados;
    }

    /**
     * Build the message.
     *
     * @return $this
     */
    public function build() {
        if ($this->situacao == 'A') {
            $mail = $this->view('mails.ficha_cliente.aprovacao', ['cliente' => $this->dados]);
            $mail->subject('------> Retorno de pedido de cadastro <------');
        }
        if ($this->situacao == 'R') {
            $mail = $this->view('mails.ficha_cliente.rejeicao', ['ficha' => $this->dados]);
            $mail->subject('------> Retorno de pedido de cadastro <------');
        }
        if ($this->situacao == 'C') {
            $mail = $this->view('mails.ficha_cliente.cadastro', ['ficha' => $this->dados]);
            $mail->subject('------> Solicitação de cadastro <------');
        }
        return $mail;
    }
}
