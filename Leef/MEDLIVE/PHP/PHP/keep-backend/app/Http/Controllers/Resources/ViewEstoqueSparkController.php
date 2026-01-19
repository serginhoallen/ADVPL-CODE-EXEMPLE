<?php

namespace App\Http\Controllers\Resources;
use DB;
use Illuminate\Http\Request;

use App\Models\Protheus\SD3;

class ViewEstoqueSparkController extends ResourceController {
    protected $is_view = true;

    public function index(Request $request){
        if (!$request->boolean('porproduto')) {
            $this->colunas = ['B1_COD','B1_DESC','B1_TIPO','LOTE_PROTHEUS','LOTE_SPARK','SALDO_PROTHEUS','SALDO_SPARK','SALDO_GERAL','VALIDADE','VALOR_TOTAL','NAOCLASSIFICADA','VALIDADE_PROTHEUS','VALIDADE_SPARK','DIVERGENCIA_VALIDADE','SALDO_CONTABIL'];

            if ($request->boolean('filial_sp')) {
                $query = DB::connection('protheus')->table('vw_estoque_spark_sp');
            } else {
                $query = DB::connection('protheus')->table('vw_estoque_spark');
            }
            
            $query = $this->applyParameters($request, $query);

            if ($request->boolean('semaenderecar')) {
                $query->where('NAOCLASSIFICADA', 0);
            }

            if ($request->boolean('aenderecar')) {
                $query->where('NAOCLASSIFICADA', 1);
            }

            if ($request->boolean('porvalidade')) {
                $query->whereRaw('LOTE_PROTHEUS = LOTE_SPARK');
            }

            $response = $this->fireQuery($request, $query)->toArray();

            if ($request->page == 1) {
                $query->columns = [];
                $query->orders = [];
                $query->selectRaw("SUM(SALDO_PROTHEUS) AS somaprotheus, SUM(SALDO_SPARK) AS somaspark, SUM(SALDO_GERAL) AS somageral, SUM(VALOR_TOTAL) AS valorgeral");
                $summaries = $query->get()[0];
                $response['somaprotheus'] = floatval($summaries->somaprotheus);
                $response['somaspark'] = floatval($summaries->somaspark);
                $response['somageral'] = floatval($summaries->somageral);
                $response['valorgeral'] = floatval($summaries->valorgeral);
            }
        } else {
            $this->colunas = ['B1_COD','B1_DESC','B1_TIPO','SALDO_SB2','SALDO_SB8','SALDO_SBF','SALDO_SPARK','DIVERGENTE','DIVERGENTE_PROTHEUS','NAOCLASSIFICADA','VALOR_TOTAL'];

            if ($request->boolean('filial_sp')) {
                $query = DB::connection('protheus')->table('vw_estoque_geral_spark_sp');
            } else {
                $query = DB::connection('protheus')->table('vw_estoque_geral_spark');
            }
            
            $query = $this->applyParameters($request, $query);

            if ($request->boolean('semaenderecar')) {
                $query->where('NAOCLASSIFICADA', 0);
            }

            if ($request->boolean('aenderecar')) {
                $query->where('NAOCLASSIFICADA', 1);
            }

            $response = $this->fireQuery($request, $query)->toArray();

            if ($request->page == 1) {
                $query->columns = [];
                $query->orders = [];
                $query->selectRaw("SUM(SALDO_SB2) AS somaprotheus, SUM(SALDO_SPARK) AS somaspark, 0 AS somageral, SUM(VALOR_TOTAL) AS valorgeral");
                $summaries = $query->get()[0];
                $response['somaprotheus'] = floatval($summaries->somaprotheus);
                $response['somaspark'] = floatval($summaries->somaspark);
                $response['valorgeral'] = floatval($summaries->valorgeral);
            }
        }

        return resposta($response);
    }

    public function fazerTransferencia(Request $request) {

    }
}


