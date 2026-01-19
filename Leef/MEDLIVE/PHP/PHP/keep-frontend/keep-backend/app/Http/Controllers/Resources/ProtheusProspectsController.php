<?php

namespace App\Http\Controllers\Resources;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

use App\Models\Protheus\SUS;
use App\Models\Datasus\Estabelecimento;

class ProtheusProspectsController extends ResourceController {
    protected $model = SUS::class;

    public function store(Request $request) {
        $request->request->add([
            'US_LOJA' => '01',
            'US_COD' => $this->model::proxCod(),
            'US_DTCAD' => date('Ymd'),
            'US_HRCAD' => date('H:i')
        ]);
        if ($cnpj = $request->get('US_CGC', null)) {
            if ($datasus = Estabelecimento::where('cnpj', $cnpj)->orWhere('cnpj_mantedora', $cnpj)->orderByDesc('cnpj')->first()) {
                $request->request->add([
                    'US_IDKEEP' => $datasus->idestabelecimento
                ]);
            }
        }
        return parent::store($request);
    }

    public function index(Request $request) {
        $query = $this->applyParameters($request);
        $query->noLock();
        if($nome = $request->get('nome')) {
            $nome = strtoupper($nome);
            $query->where('US_NREDUZ', 'like', "%$nome%");
        }
        if($cnpj = $request->get('cnpj')) {
            $query->where('US_CGC', 'like', "%$cnpj%");
        }
        if($cidade = $request->get('cidade')) {
            $cidade = strtoupper($cidade);
            $query->where('US_MUN', 'like', "%$cidade%");
        }
        $resource = $this->fireQuery($request, $query);
        return resposta($resource->toArray());
    }
}
