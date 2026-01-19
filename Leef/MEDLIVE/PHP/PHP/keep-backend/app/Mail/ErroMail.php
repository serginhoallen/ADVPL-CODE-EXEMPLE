<?php

namespace App\Mail;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Mail\Mailable;
use Illuminate\Queue\SerializesModels;

class ErroMail extends Mailable
{
    use Queueable, SerializesModels;

    private $processo;
    private $erros;
    /**
     * Create a new message instance.
     *
     * @return void
     */
    public function __construct($processo, $erros = []) {
        $this->processo = $processo;
        $this->erros = $erros;
    }

    /**
     * Build the message.
     *
     * @return $this
     */
    public function build()
    {
        return $this->view('mails.erro', ['erros' => $this->erros, 'processo' => $this->processo])
            ->subject('------> Erro de processo <------')
            ->to('ti@medlive.com.br');
    }
}
