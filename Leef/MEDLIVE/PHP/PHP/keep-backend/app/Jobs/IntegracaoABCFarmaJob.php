<?php

namespace App\Jobs;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use Illuminate\Support\Facades\Http;
use DB;

use App\Models\ABCFarma\Produto;
use App\Models\Protheus\SZA;
use App\Models\Protheus\Z07;

class IntegracaoABCFarmaJob implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    private $funcao = null;

    /**
     * Create a new job instance.
     *
     * @return void
     */
    public function __construct($funcao) {
        $this->funcao = $funcao;
    }

    /**
     * Execute the job.
     *
     * @return void
     */
    public function handle() {
        switch ($this->funcao) {
            case 'download': $this->download(); break;
            case 'atualizar': $this->atualizar(); break;
            default: break;
        }
    }

    private function download() {
        $pagina = 1;
        $totalPages = 0;
        do {
            $response = Http::asForm()->post(config('abcfarma.url'), [
                'cnpj_cpf' => config('abcfarma.login'),
                'senha' => config('abcfarma.password'),
                'cnpj_sh' => config('abcfarma.login'),
                'pagina' => $pagina
            ]);
            $response->throw();
            if ($response->successful()) {
                $response = $response->json();
                $totalPages = $response['total_paginas'];
                $pagina++;

                foreach ($response['data'] as $produto) {
                    $produto['updated_at'] = date('Y-m-d H:i:s');
                    DB::table('abcfarma_produtos')->updateOrInsert(
                        ['id_produto' => $produto['ID_PRODUTO']],
                        array_change_key_case($produto)
                    );
                }
            }
        } while ($pagina <= $totalPages);
    }

    private function atualizar() {
        foreach(Produto::cursor() as $produto) {
            $this->linhaToSZA($produto);
            $this->linhaToZ07($produto);
        }
    }


    private function linhaToSZA(Produto $produto) {
        //PF0%
        // SZA::updateOrCreate([ 'ZA_EAN' => $produto->ean, 'ZA_PERCENT' => 0 ],
        // [
        //     'ZA_FILIAL' => '0101',
        //     'ZA_VALOR' => $produto->pmc_0,
        //     'ZA_VALPF' => $produto->pf_0,
        //     'ZA_ZFRANCA' => 'N',
        //     'ZA_ORIGEM' => 'ABCFARMA'
        // ]);
        //PF12%
        SZA::updateOrCreate([ 'ZA_EAN' => $produto->ean, 'ZA_PERCENT' => 12 ],
        [
            'ZA_FILIAL' => '0101',
            'ZA_VALOR' => $produto->pmc_12,
            'ZA_VALPF' => $produto->pf_12,
            'ZA_ZFRANCA' => 'N',
            'ZA_ORIGEM' => 'ABCFARMA'
        ]);
        //PF17%
        SZA::updateOrCreate([ 'ZA_EAN' => $produto->ean, 'ZA_PERCENT' => 17 ],
        [
            'ZA_FILIAL' => '0101',
            'ZA_VALOR' => $produto->pmc_17,
            'ZA_VALPF' => $produto->pf_17,
            'ZA_ZFRANCA' => 'N',
            'ZA_ORIGEM' => 'ABCFARMA'
        ]);
        //PF17.5
        SZA::updateOrCreate([ 'ZA_EAN' => $produto->ean, 'ZA_PERCENT' => 17.5 ],
        [
            'ZA_FILIAL' => '0101',
            'ZA_VALOR' => $produto->pmc_17_5,
            'ZA_VALPF' => $produto->pf_17_5,
            'ZA_ZFRANCA' => 'N',
            'ZA_ORIGEM' => 'ABCFARMA'
        ]);
        //PF18
        SZA::updateOrCreate([ 'ZA_EAN' => $produto->ean, 'ZA_PERCENT' => 18 ],
        [
            'ZA_FILIAL' => '0101',
            'ZA_VALOR' => $produto->pmc_18,
            'ZA_VALPF' => $produto->pf_18,
            'ZA_ZFRANCA' => 'N',
            'ZA_ORIGEM' => 'ABCFARMA'
        ]);
        //PF20
        SZA::updateOrCreate([ 'ZA_EAN' => $produto->ean, 'ZA_PERCENT' => 20 ],
        [
            'ZA_FILIAL' => '0101',
            'ZA_VALOR' => $produto->pmc_20,
            'ZA_VALPF' => $produto->pf_20,
            'ZA_ZFRANCA' => 'N',
            'ZA_ORIGEM' => 'ABCFARMA'
        ]);
    }

    private function linhaToZ07(Produto $produto) {
        Z07::updateOrCreate([ 'Z07_EAN1' => $produto->ean ],
        [
            'Z07_PATIV' => substr($produto->composicao, 0, 100),
            'Z07_CNPJ' => '', 
            'Z07_LABOR' => substr($produto->nome_fabricante, 0, 50),
            'Z07_GGREM' => substr($produto->ggrem, 0, 15),
            'Z07_REGIST' => substr($produto->registro_anvisa, 0, 13),
            'Z07_EAN1' => $produto->ean,
            'Z07_EAN2' => $produto->ean,
            'Z07_EAN3' => $produto->ean,
            'Z07_PRODUT' => substr($produto->nome, 0, 50),
            'Z07_APRES' => substr($produto->descricao, 0, 100),
            'Z07_CLASSE' => substr($produto->classe_terapeutica, 0, 50),
            'Z07_TIPO' => substr($produto->descricao_tipo_produto, 0, 10),
            // 'Z07_PFSIMP' => 0,
            // 'Z07_PF00' => $produto->pf_0,
            'Z07_PF12' => $produto->pf_12,
            'Z07_PF17' => $produto->pf_17,
            'Z07_PF17A' => $produto->pf_17_alc,
            'Z07_PF175' => $produto->pf_17_5,
            'Z07_PF175A' => $produto->pf_17_5_alc,
            'Z07_PF18' => $produto->pf_18,
            'Z07_PF18A' => $produto->pf_18_alc,
            'Z07_PF20' => $produto->pf_20,
            'Z07_ORIGEM' => 'ABCFARMA'
        ]);
    }
}
