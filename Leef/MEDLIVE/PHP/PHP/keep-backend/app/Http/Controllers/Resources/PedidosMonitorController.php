<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Http;
use DB;
use Storage;

use App\Models\Protheus\SF2;

class PedidosMonitorController extends ResourceController {
    protected $is_view = true;
    protected $colunas = ['PEDIDO','CODCLIENTE','LOJA','CLIENTE','VENDEDOR','CIDADE','TRANSPORTADORA','ORDEM','NOTA','SERIE','VALOR','COD_STATUS_PROTHEUS','STATUS_PROTHEUS','COD_STATUS_SPARK','STATUS_SPARK','COD_STATUS_SEFAZ','STATUS_SEFAZ','SITUACAO','EMISSAO','DATALIB','SEGMENTO'];
    
    public function index(Request $request){
        $query = DB::connection('protheus')->table('vw_monitor_pedidos');
        $query = $this->applyParameters($request, $query);
        $query->orderBy('NOTA', 'desc');
        $query->orderBy('PEDIDO', 'desc');

        if ($f = $request->get('filtroclientes', null)) {
            if ($f == '000002') {
                $query->where('SEGMENTO', '<>', '000001');
            } else {
                $query->where('SEGMENTO', $f);
            }
        }

        return resposta($this->fireQuery($request, $query));
    }

    public function imprimirNota(Request $request) {
        $request->validate([
            'filial' => 'required',
            'notafiscal' => 'required'
        ]);
        $response = Http::post(config('protheus.webservice.rest.impressaodanfe'), [ 
            'FILIAL' => $request->filial,
            'EMPRESA' => '01',
            'SERIE' => '1',
            'NF' => $request->notafiscal
        ])->body();
        if (@json_decode($response)) {
            abort(402, 'Não foi possível gerar a impressão.');
        } else {
            if (Storage::put($request->notafiscal . '.pdf', $response)) {
                return response()->download(storage_path("app/{$request->notafiscal}.pdf"))->deleteFileAfterSend();
            }
            abort(402, 'Não foi possível gerar a impressão.');
        }
    }

    public function imprimirSaoMiguel(Request $request) {
        $request->validate([
            'notas' => 'required|array'
        ]);
        $retornos = collect();
        foreach ($request->notas as $nota) {
            $retornos->push(['erro' => SF2::imprimirSaoMiguel($nota), 'nota' => $nota]);
        }
        return resposta($retornos->where('erro', true)->values(), false, 'Comando executado!');
    }
}


