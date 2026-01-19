<?php

namespace App\Exports;

use Illuminate\Contracts\View\View;
use Maatwebsite\Excel\Concerns\FromView;

class RelatorioVisitasDiarioFromView implements FromView {
    private $itens;

    public function __construct($itens) {
        $this->itens = $itens;
    }


    public function view(): View  {
        return view('mails.visitas.anexo', [
            'dados' => $this->itens
        ]);
    }
}
