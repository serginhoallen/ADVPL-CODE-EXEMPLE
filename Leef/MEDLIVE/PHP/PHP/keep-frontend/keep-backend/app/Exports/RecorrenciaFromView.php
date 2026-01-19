<?php

namespace App\Exports;

use Illuminate\Contracts\View\View;
use Maatwebsite\Excel\Concerns\FromView;

class RecorrenciaFromView implements FromView {
    private $itens;

    public function __construct($itens) {
        $this->itens = $itens;
    }


    public function view(): View  {
        return view('mails.integracoes.recorrencia.table', [
            'itens' => $this->itens
        ]);
    }
}
