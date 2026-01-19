<?php

namespace App\Jobs;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;

use App\Models\Protheus\SA1;
use App\Models\Protheus\AC8;
use App\Models\Protheus\SU5;

class ImportaContatosEOX implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    public $tries = 2;
    public $timeout = 54000;

    private $contatosFile;
    private $empresasFile;
    /**
     * Create a new job instance.
     *
     * @return void
     */
    public function __construct($contatosFile, $empresasFile) {
        $this->contatosFile = $contatosFile;
        $this->empresasFile = $empresasFile;
    }

    /**
     * Execute the job.
     *
     * @return void
     */
    public function handle() {
        if (!$this->contatosFile || !$this->empresasFile) {
            return;
        }
        $cabecalho = true;
        $empresas = collect();
        $contatos = collect();
        //Carrega empresas
        $file = fopen($this->empresasFile->getPathName(), 'r');
        while (($linha = fgetcsv($file, 0, chr(9))) !== FALSE){
            if ($cabecalho) {
                $cabecalho = !$cabecalho;
                continue;
            }
            $empresas->push([
                'idcliente' => $linha[0],
                'cliente' => substr($linha[41], 0, -3),
                'loja' => substr($linha[41], -2) 
            ]);
        }
        //Carrega Contatos
        $cabecalho = true;
        $file = fopen($this->contatosFile->getPathName(), 'r');
        $ultCodProtheus = SU5::withoutGlobalScope('semdeletados')->max('U5_CODCONT');
        while (($linha = fgetcsv($file, 0, ';')) !== FALSE){
            if ($cabecalho) {
                $cabecalho = !$cabecalho;
                continue;
            }
            $ultCodProtheus++;
            if ($empresaEox = $empresas->firstWhere('idcliente', $linha[30])) {
                if ($cliente = SA1::where([ 'A1_COD' => $empresaEox['cliente'], 'A1_LOJA' => $empresaEox['loja'] ])->first(['A1_COD','A1_LOJA'])) {
                    $contatoProtheus = SU5::create([
                        'U5_FILIAL' => '01',
                        'U5_CODCONT' => str_pad($ultCodProtheus, 6, '0', STR_PAD_LEFT),
                        'U5_CONTAT' => substr($linha[3], 0, 30),
                        'U5_DDD' => strlen($linha[10]) <= 3 ? $linha[10] : '',
                        'U5_FONE' => str_replace(' ', '', $linha[4]), 
                        'U5_EMAIL' => trim($linha[13]),
                        'U5_FCOM1' => strlen($linha[10]) > 3 ? $linha[10] : '',
                        'U5_MSBLQL' => '2',
                        'U5_CODUSR' => '000000',
                        'U5_SOLICTE' => '2',
                        'U5_ATIVO' => '1',
                        'U5_CLIENTE' => $cliente->A1_COD,
                        'U5_LOJA' => $cliente->A1_LOJA
                    ]);
                    AC8::create([
                        'AC8_FILIAL' => '01',
                        'AC8_FILENT' => '01',
                        'AC8_ENTIDA' => 'SA1',
                        'AC8_CODENT' => "{$cliente->A1_COD} {$cliente->A1_LOJA}",
                        'AC8_CODCON' => str_pad($ultCodProtheus, 6, '0', STR_PAD_LEFT)
                    ]);
                }
            }
        }
    }
}
