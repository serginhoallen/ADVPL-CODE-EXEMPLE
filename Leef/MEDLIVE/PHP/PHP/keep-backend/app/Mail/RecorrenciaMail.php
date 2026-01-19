<?php

namespace App\Mail;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Mail\Mailable;
use Illuminate\Queue\SerializesModels;
use Excel;

use App\Models\IA\Recorrencia\Email;
use App\Exports\RecorrenciaFromView;


class RecorrenciaMail extends Mailable
{
    use Queueable, SerializesModels;

    private $metricas;
    /**
     * Create a new message instance.
     *
     * @return void
     */
    public function __construct($metricas) {
        $this->metricas = $metricas;
    }

    /**
     * Build the message.
     *
     * @return $this
     */
    public function build()
    {
        $view = $this->view('mails.integracoes.recorrencia.corpo')
            ->subject("---> Clientes Recorrentes <---")
            ->with([
                'itens' => $this->metricas
            ]);
        if ($file = Excel::store(new RecorrenciaFromView($this->metricas), 'recorrencia.xlsx', 'exports')) {
            $view->attach(storage_path('app/exports/recorrencia.xlsx'));
        }    
        foreach ($this->metricas as $metrica) {
            Email::updateOrCreate(['idcliente' => $metrica->idcliente, 'idproduto' => $metrica->idproduto, 'envio' => date('Y-m-d H:i:s')]);
        }
        return $view;
    }
}
