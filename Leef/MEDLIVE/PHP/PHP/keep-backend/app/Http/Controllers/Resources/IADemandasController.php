<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;

use App\Models\IA\Demandas\Demanda;

class IADemandasController extends ResourceController {
    protected $model = Demanda::class;

    public function analiseCritica(Request $request) {
        $novosItens = collect();
        $query = (new Demanda)->query();
        $query->previsaoVenda();
        $dados = $this->applyParameters($request, $query);
        $dados = $this->fireQuery($request, $dados);
        $ano = date('Y');
        $dados->transform(function($item) use($ano){
            $historicos = (clone $item)->historico;
            for ($i=1; $i < 13; $i++) { 
                $chave = 'mes'.$i;
                $item->{$chave} = $historicos->where('ano', $ano)
                    ->where('mes', $i)
                    ->sum('quantidade_venda');
            }
            return $item;
        }); 
        return resposta($dados, false, 'Consulta realizada!');
    }
}
