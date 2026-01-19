<?php

namespace App\Jobs;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use Mail;

use App\Models\UsuarioLembrete;
use App\Mail\LembreteMail;

class LembretesJob implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    /**
     * Create a new job instance.
     *
     * @return void
     */
    public function __construct()
    {
        //
    }

    /**
     * Execute the job.
     *
     * @return void
     */
    public function handle() {
        $hora = date('Y-m-d H:i:00');
        $lembretes = UsuarioLembrete::where('agendado_para', $hora)->get();
        foreach ($lembretes as $lembrete) {
            if ($email = $lembrete->usuario->email) {
                $message = (new LembreteMail($lembrete))->onQueue('emails');
                Mail::to($email)
                    ->bcc('fhelfer@medlive.com.br')
                    ->queue($message);
            }
            $lembrete->executado = 'T';
            $lembrete->save();
        }
    }
}
