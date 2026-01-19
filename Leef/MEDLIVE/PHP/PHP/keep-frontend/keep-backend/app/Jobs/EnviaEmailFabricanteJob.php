<?php

namespace App\Jobs;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use Carbon\Carbon;
use Mail;

use App\Models\AgendamentoNfFabricante;
use App\Models\Protheus\SB1;
use App\Models\Protheus\SD2;
use App\Models\Protheus\SF2;
use App\Mail\NFFornecedorMail;

class EnviaEmailFabricanteJob implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    private $data;
    public $tries = 1;
    public $timeout = 54000;
    /**
     * Create a new job instance.
     *
     * @return void
     */
    public function __construct(Carbon $data = null) {
        $this->data = $data ?? Carbon::now();
    }

    /**
     * Execute the job.
     *
     * @return void
     */
    public function handle() {
        $hoje = $this->data;
        $agendamentos = AgendamentoNfFabricante::all();
        foreach ($agendamentos as $agendamento) {
            if ($agendamento->recorrencia == 'M' && $hoje->day != 1) {
                continue;
            } else if ($agendamento->recorrencia == 'S' && $hoje->dayOfWeek != 1) {
                continue;
            } else if (!in_array($agendamento->recorrencia, ['M','S','D'])) {
                continue;
            }
            //Busca produtos
            $query = SB1::where([
                'B1_FILIAL' => '0101',
                'B1_MSBLQL' => '2', 
                'B1_MCODF' => $agendamento->codigo,
                'B1_LOJFAB' => $agendamento->loja
            ]);
            if ($agendamento->produtos) {
                $p = explode(';', $agendamento->produtos);
                $query->where(function($q) use($p){
                    foreach ($p as $z) {
                        $q->orWhere('B1_COD', $z);
                    }
                });
            }
            $produtos = $query->select('B1_COD','B1_MFABR')->get();
            if ($produtos->count() == 0) {
                continue;
            }
            //Busca Notas dos produtos
            $query2 = SD2::where('D2_FILIAL', '0101');
            $query2->where(function($q) use($produtos){
                foreach ($produtos as $p) {
                    $q->orWhere('D2_COD', $p->B1_COD);
                }
            });
            $dataini = $hoje->copy();
            $datafim = $hoje->copy();
            switch ($agendamento->recorrencia) {
                case 'M': $dataini->subMonth()->startOfMonth(); $datafim->subMonth()->endOfMonth(); break;
                case 'S': $dataini->subWeek()->startOfWeek(); $dataini->subWeek()->endOfWeek(); break;
                default: $dataini->subDay(); $datafim->subDay(); break;
            }
            $query2->whereBetween('D2_EMISSAO', [$dataini->format('Ymd'), $datafim->format('Ymd')]);
            $itens = $query2->select('D2_DOC','D2_FILIAL','D2_SERIE','D2_CLIENTE','D2_LOJA')->get();
            if ($itens->count() == 0) {
                continue;
            }
            $notas = collect();
            foreach ($itens as $item) {
                $notas->push($item->nota);
            }
            $notas = $notas->unique()->values();
            //Gerar PDFs
            $arquivos = [];
            foreach ($notas as $nota) {
                $pdf = $nota->danfe->gerarPDF();
                $arquivos[$nota->F2_DOC . '_' . $nota->F2_SERIE] = $pdf;
            }
            if (count($arquivos) > 0) {
                $mail = Mail::to(explode(';', str_replace(' ', '', strtolower($agendamento->destinatario))))->bcc('ti@medlive.com.br');
                if (!empty($agendamento->copia)) {
                    $mail->cc(explode(';', str_replace(' ', '', strtolower($agendamento->copia))));
                }
                $mail->send(new NFFornecedorMail($produtos->first()->B1_MFABR, $arquivos, $dataini, $agendamento->recorrencia));
            }
        }
    }
}
