<?php

namespace App\Jobs;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;

use App\Models\Datasus\Especialidade;
use App\Models\CRM\ProdutoEspecialidade;

class ImportaProdEspecialidadeJob implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    private $especialidades;
    private $produtos;
    /**
     * Create a new job instance.
     *
     * @return void
     */
    public function __construct($especialidades = null, $produtos = null) {
        $this->especialidades = $especialidades;
        $this->produtos = $produtos;
    }

    /**
     * Execute the job.
     *
     * @return void
     */
    public function handle() {
        if ($this->especialidades) {
            $cabecalho = true;
            $file = fopen($this->especialidades->getPathName(), 'r');
            while (($data = fgetcsv($file, 0, ",")) !== FALSE){
                if (!$cabecalho) {
                    Especialidade::firstOrCreate(['descricao' => $data[1]]);
                } else {
                    $cabecalho = !$cabecalho;
                }
            }
        }
        if ($this->produtos) {
            $cabecalho = true;
            $file = fopen($this->produtos->getPathName(), 'r');
            while (($data = fgetcsv($file, 0, ",")) !== FALSE){
                if (!$cabecalho) {
                    ProdutoEspecialidade::updateOrCreate(['codigo_protheus' => $data[2]], [
                        'idespecialidade' => Especialidade::firstOrCreate(['descricao' => $data[1]])->idespecialidade,
                        'observacoes' => $data[4]
                    ]);
                } else {
                    $cabecalho = !$cabecalho;
                }
            }
        }
    }
}
