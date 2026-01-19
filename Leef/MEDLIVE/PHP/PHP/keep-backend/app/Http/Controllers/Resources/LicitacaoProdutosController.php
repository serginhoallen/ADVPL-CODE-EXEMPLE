<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;
use App\Models\LicitacaoProdutos;
use App\Models\LicitacaoTabelaICM;
use App\Models\Protheus\SB1;

class LicitacaoProdutosController extends ResourceController {
    protected $model = LicitacaoProdutos::class;

    public function tabelas_icm(Request $request){
        return resposta(LicitacaoTabelaICM::all());
    }

    public function store(Request $request) {
        $model = new $this->model;
        $model->fill($request->all());
        if ($request->has('codigo')) {
            $sb1 = SB1::where(['B1_FILIAL' => '0101', 'B1_COD' => $request->codigo])->first();
            if ($sb1) {
                $model->recno_sb1 = $sb1->R_E_C_N_O_;
                $model->recno_sa2 = $sb1->fabricante->R_E_C_N_O_;
                $model->fornecedor = $sb1->fabricante->A2_NOME;
                $model->qtd_embalagem =intval($sb1->B1_CONV);
                $model->unidade = $sb1->B1_UM;
                $model->unidade2 = $sb1->B1_SEGUM;
                $model->recno_sz4 = $sb1->classe->R_E_C_N_O_;
                $model->classe = $sb1->classe->Z4_DESC;
                $model->recno_sz5 = $sb1->subclasse->R_E_C_N_O_;
                $model->subclasse = $sb1->subclasse->Z5_DESC;
            }
        }
        if ($model->save()) {
            return resposta($model, false, 'Criado com sucesso', 201);
        } else {
            return resposta($model, true, 'Erro na criação'); 
        }
    }

    public function update(Request $request, $id) {
        if ($model = $this->model::find($id)) {
            $model->fill($request->all());
            if ($request->has('codigo')) {
                $sb1 = SB1::where(['B1_FILIAL' => '0101', 'B1_COD' => $request->codigo])->first();
                if ($sb1) {
                    $model->recno_sb1 = @$sb1->R_E_C_N_O_;
                    $model->recno_sa2 = @$sb1->fabricante->R_E_C_N_O_;
                    $model->fornecedor = @$sb1->fabricante->A2_NOME;
                    $model->qtd_embalagem = intval(@$sb1->B1_CONV);
                    $model->unidade = @$sb1->B1_UM;
                    $model->unidade2 = @$sb1->B1_SEGUM;
                    $model->recno_sz4 = @$sb1->classe->R_E_C_N_O_;
                    $model->classe = @$sb1->classe->Z4_DESC;
                    $model->recno_sz5 = @$sb1->subclasse->R_E_C_N_O_;
                    $model->subclasse = @$sb1->subclasse->Z5_DESC;
                }
            }
            $model->save();
            return $model;
        }
        return resposta($model, true, 'Não atualizado');
    }
}
