<?php

namespace App\Mail;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Mail\Mailable;
use Illuminate\Queue\SerializesModels;

use App\Models\UsuarioLembrete;

class LembreteMail extends Mailable
{
    use Queueable, SerializesModels;

    private $lembrete;
    /**
     * Create a new message instance.
     *
     * @return void
     */
    public function __construct(UsuarioLembrete $lembrete) {
        $this->lembrete = $lembrete;
    }

    /**
     * Build the message.
     *
     * @return $this
     */
    public function build()
    {
        return $this->view('mails.lembrete', ['lembrete' => $this->lembrete])
            ->subject("---> Lembrete <---");
    }
}
