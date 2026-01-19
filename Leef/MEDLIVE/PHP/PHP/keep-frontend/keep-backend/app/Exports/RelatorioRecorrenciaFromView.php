<?php

namespace App\Exports;

use Illuminate\Contracts\View\View;
use Maatwebsite\Excel\Concerns\FromView;

class RelatorioRecorrenciaFromView implements FromView {
    private $dados;

    public function __construct($dados) {
        $this->dados = $dados;
    }


    public function view(): View  {
        return view('mails.integracoes.relatoriorecorrencia.table', [
            'dados' => $this->dados
        ]);
    }
}
