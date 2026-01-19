<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Protheus\BI_FATURAMENTO;
use Phpml\Regression\LeastSquares;

class MachineLearningController extends Controller {
    public function regressao() {
        $vendas = BI_FATURAMENTO::where('CodProduto', '00353')
            ->whereDate('DataEmissao', '<=', '20200430')
            ->select('CodProduto','DataEmissao','Qtde','VlrUnitario')->get();
        $targets = [];
        $samples = [];
        $vendas->map(function($item) use (&$targets, &$samples){
            array_push($samples, [
                intval(substr($item->DataEmissao, 0, 4)),
                intval(substr($item->DataEmissao, 5, 2))
            ]);
            array_push($targets, intval($item->Qtde));
        });
        $regression = new LeastSquares();
        $regression->train($samples, $targets);
        return $regression->predict([2020, 5]);
    }
}
