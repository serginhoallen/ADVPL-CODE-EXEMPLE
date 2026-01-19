<?php

namespace App\Jobs;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use DB;
use Storage;

use App\Models\Protheus\SZA;
use App\Models\Protheus\Z07;

class ImportaAnvisaJob implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    private $arquivo;
    public $timeout = 14400;
    /**
     * Create a new job instance.
     *
     * @return void
     */
    public function __construct($arquivo) {
        $this->arquivo = $arquivo;
    }

    /**
     * Execute the job.
     *
     * @return void
     */
    public function handle() {
        if (!$this->arquivo) {
            return;
        }
        $cabecalho = true;
        $file = fopen(storage_path('app/'.$this->arquivo), 'r');
        while (($linha = fgetcsv($file, 0, ';')) !== FALSE){
            if ($cabecalho && $linha[0] == 'SUBSTÂNCIA') {
                if ($cabecalho) {
                    $cabecalho = !$cabecalho;
                    //Limpa tabela
                    DB::connection('protheus')->table('SZA010')->delete();
                    DB::connection('protheus')->table('Z07010')->delete();
                    continue;
                } 
            }
            if (!$cabecalho) {
                $this->linhaToSZA($linha);
                $this->linhaToZ07($linha);
            }
        }
        unlink(storage_path('app/'.$this->arquivo));
    }

    private function linhaToSZA($linha) {
        //PF0%
        SZA::create([
            'ZA_FILIAL' => '0101',
            'ZA_EAN' => trim($linha[5]),
            'ZA_PERCENT' => 0,
            'ZA_VALOR' => convertNumber($linha[23], 'pt', 'en'),
            'ZA_VALPF' => convertNumber($linha[14], 'pt', 'en'),
            'ZA_ZFRANCA' => 'N',
            'ZA_ORIGEM' => 'ANVISA'
        ]);
        //PF12%
        SZA::create([
            'ZA_FILIAL' => '0101',
            'ZA_EAN' => trim($linha[5]),
            'ZA_PERCENT' => 12,
            'ZA_VALOR' => convertNumber($linha[24], 'pt', 'en'),
            'ZA_VALPF' => convertNumber($linha[15], 'pt', 'en'),
            'ZA_ZFRANCA' => 'N',
            'ZA_ORIGEM' => 'ANVISA'
        ]);
        //PF17%
        SZA::create([
            'ZA_FILIAL' => '0101',
            'ZA_EAN' => trim($linha[5]),
            'ZA_PERCENT' => 17,
            'ZA_VALOR' => convertNumber($linha[25], 'pt', 'en'),
            'ZA_VALPF' => convertNumber($linha[16], 'pt', 'en'),
            'ZA_ZFRANCA' => 'N',
            'ZA_ORIGEM' => 'ANVISA'
        ]);
        //PF17.5
        SZA::create([
            'ZA_FILIAL' => '0101',
            'ZA_EAN' => trim($linha[5]),
            'ZA_PERCENT' => 17.5,
            'ZA_VALOR' => convertNumber($linha[27], 'pt', 'en'),
            'ZA_VALPF' => convertNumber($linha[18], 'pt', 'en'),
            'ZA_ZFRANCA' => 'N',
            'ZA_ORIGEM' => 'ANVISA'
        ]);
        //PF18
        SZA::create([
            'ZA_FILIAL' => '0101',
            'ZA_EAN' => trim($linha[5]),
            'ZA_PERCENT' => 18,
            'ZA_VALOR' => convertNumber($linha[29], 'pt', 'en'),
            'ZA_VALPF' => convertNumber($linha[20], 'pt', 'en'),
            'ZA_ZFRANCA' => 'N',
            'ZA_ORIGEM' => 'ANVISA'
        ]);
        //PF20
        SZA::create([
            'ZA_FILIAL' => '0101',
            'ZA_EAN' => trim($linha[5]),
            'ZA_PERCENT' => 20,
            'ZA_VALOR' => convertNumber($linha[31], 'pt', 'en'),
            'ZA_VALPF' => convertNumber($linha[22], 'pt', 'en'),
            'ZA_ZFRANCA' => 'N',
            'ZA_ORIGEM' => 'ANVISA'
        ]);
    }

    private function linhaToZ07($linha) {
        Z07::create([
            'Z07_PATIV' => utf8_encode(tirarAcentos(substr($linha[0], 0, 100))),
            'Z07_CNPJ' => utf8_encode(tirarAcentos(substr($linha[1], 0, 18))), 
            'Z07_LABOR' => utf8_encode(tirarAcentos(substr($linha[2], 0, 50))),
            'Z07_GGREM' => utf8_encode(tirarAcentos(substr($linha[3], 0, 15))),
            'Z07_REGIST' => utf8_encode(tirarAcentos(substr($linha[4], 0, 13))),
            'Z07_EAN1' => utf8_encode(tirarAcentos(substr($linha[5], 0, 15))),
            'Z07_EAN2' => utf8_encode(tirarAcentos(substr($linha[6], 0, 15))),
            'Z07_EAN3' => utf8_encode(tirarAcentos(substr($linha[7], 0, 15))),
            'Z07_PRODUT' => utf8_encode(tirarAcentos(substr($linha[8], 0, 50))),
            'Z07_APRES' => utf8_encode(tirarAcentos(substr($linha[9], 0, 100))),
            'Z07_CLASSE' => utf8_encode(tirarAcentos(substr($linha[10], 0, 50))),
            'Z07_TIPO' => utf8_encode(tirarAcentos(substr($linha[11], 0, 10))),
            'Z07_PFSIMP' => convertNumber($linha[13], 'pt', 'en'),
            'Z07_PF00' => convertNumber($linha[14], 'pt', 'en'),
            'Z07_PF12' => convertNumber($linha[15], 'pt', 'en'),
            'Z07_PF17' => convertNumber($linha[16], 'pt', 'en'),
            'Z07_PF17A' => convertNumber($linha[17], 'pt', 'en'),
            'Z07_PF175' => convertNumber($linha[18], 'pt', 'en'),
            'Z07_PF175A' => convertNumber($linha[19], 'pt', 'en'),
            'Z07_PF18' => convertNumber($linha[20], 'pt', 'en'),
            'Z07_PF18A' => convertNumber($linha[21], 'pt', 'en'),
            'Z07_PF20' => convertNumber($linha[22], 'pt', 'en'),
            'Z07_ORIGEM' => 'ANVISA'
        ]);
    }
}
