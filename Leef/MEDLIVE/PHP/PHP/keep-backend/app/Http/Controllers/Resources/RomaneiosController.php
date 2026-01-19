<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;
use PDF;

use App\Models\Romaneio;
use App\Models\Protheus\SF2;

class RomaneiosController extends ResourceController {
    protected $model = Romaneio::class;

    public function montarCarga($id) {
        $romaneio = Romaneio::find($id);
        if ($romaneio) {
            if ($romaneio = Romaneio::montaCarga($romaneio)) {
                return resposta($romaneio, false, 'Carga efetuada!'); 
            }
            return resposta(null, true, 'Verifique as notas fiscais vinculadas!', 400);
        } else {
            return resposta(null, true, 'Falha na montagem de carga');
        }
    }

    public function imprimir($id) {
        $romaneio = Romaneio::find($id);
        $notas = SF2::whereIn('R_E_C_N_O_', $romaneio->itens->pluck('recno_sf2'))->get();
        $pdf = PDF::loadView('pdf.romaneio', ['notas' => $notas, 'romaneio' => $romaneio]);
        return $pdf->download('romaneio.pdf');
    }

    public function desmontarCarga($id) {
        $romaneio = Romaneio::find($id);
        if ($romaneio) {
            $romaneio = Romaneio::desmontaCarga($romaneio);
            return resposta($romaneio, false, 'Desmonta Carga efetuado!');
        } else {
            return resposta(null, true, 'Falha na desmontagem de carga');
        }
    }

    
}
