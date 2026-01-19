<?php

namespace App\Mail;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Mail\Mailable;
use Illuminate\Queue\SerializesModels;
use Excel;

use App\Models\IA\Recorrencia\Email;
use App\Exports\RelatorioVisitasDiarioFromView;


class RelatorioVisitasDiarioMail extends Mailable
{
    use Queueable, SerializesModels;

    private $apontmaentos;
    /**
     * Create a new message instance.
     *
     * @return void
     */
    public function __construct($apontmaentos) {
        $this->apontmaentos = $apontmaentos;
    }

    /**
     * Build the message.
     *
     * @return $this
     */
    public function build()
    {
        $view = $this->view('mails.visitas.relatoriodiario')
            ->subject("---> Relatório de Visitas Diário <---");
        if ($file = Excel::store(new RelatorioVisitasDiarioFromView($this->apontmaentos), 'visitas.xlsx', 'exports')) {
            $view->attach(storage_path('app/exports/visitas.xlsx'));
        }
        return $view;
    }
}
