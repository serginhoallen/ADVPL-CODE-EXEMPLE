<?php

namespace App\Mail;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Mail\Mailable;
use Illuminate\Queue\SerializesModels;
use Storage;

class NFFornecedorMail extends Mailable
{
    use Queueable, SerializesModels;

    private $fornecedor;
    private $notas;
    private $data;
    private $recorrencia;
    /**
     * Create a new message instance.
     *
     * @return void
     */
    public function __construct(string $fornecedor, array $notas, \Carbon\Carbon $data, string $recorrencia) {
        $this->fornecedor = $fornecedor;
        $this->notas = $notas;
        $this->data = $data;
        $this->recorrencia = $recorrencia;
    }

    /**
     * Build the message.
     *
     * @return $this
     */
    public function build()
    {
        $mail = $this->view('mails.nfs_fornecedor.relatorio', [
            'fornecedor' => $this->fornecedor
        ]);

        $descperiodo = '';
        switch ($this->recorrencia) {
            case 'M': $descperiodo = $this->data->locale('pt')->monthName; break;
            case 'S': $descperiodo = 'Sem. ' . $this->data->weekOfMonth . ' de ' . $this->data->locale('pt')->monthName; break;
            case 'D': $descperiodo = $this->data->format('d/m/Y'); break;
        }

        $mail->subject("Relação de Notas Fiscais ($descperiodo)");
        $mail->from('erp@medlive.com.br', 'Keep Medlive');
        
        foreach ($this->notas as $numero => $arquivo) {
            $path = Storage::disk('notas_saida')->put("$numero.pdf", $arquivo);
            $mail->attach(storage_path("app/notas_saida/$numero.pdf"), [
                'as' => "$numero.pdf",
                'mime' => 'application/pdf',
            ]);
        }

        return $mail;
    }
}
