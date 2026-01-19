<?php

namespace App\Mail;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Mail\Mailable;
use Illuminate\Queue\SerializesModels;
use Excel;

use App\Exports\RelatorioRecorrenciaFromView;

class RelatorioRecorrenciaMail extends Mailable
{
    use Queueable, SerializesModels;

    private $dados;
    /**
     * Create a new message instance.
     *
     * @return void
     */
    public function __construct($dados) {
        $this->dados = $dados;
    }

    /**
     * Build the message.
     *
     * @return $this
     */
    public function build() {
        $view = $this->view('mails.integracoes.relatoriorecorrencia.corpo')
            ->subject("---> Relatório de Interações ({$this->dados[0]['reg']->fabricante->nome}) <---")
            ->with([
                'dados' => $this->dados
            ]);
        if ($file = Excel::store(new RelatorioRecorrenciaFromView($this->dados), 'relatoriorecorrencia.xlsx', 'exports')) {
            $view->attach(storage_path('app/exports/relatoriorecorrencia.xlsx'));
        }
        return $view;
    }
}
