<?php

namespace App\Models;

use DB;

use App\Models\Protheus\SD2;
use App\Models\Protheus\SC6;
use App\Models\Protheus\SF2;

class BIFaturamentoDivergente extends BaseModel {
    protected $fillable = [ 'filial','pedido','vendedor','notafiscal','codcliente','loja','cliente','segmento','codproduto','armazem','emissao','qtd_pedido','vlr_unit','qtd_faturada',
                            'qtd_cancelada','qtd_coletada','saldo','vlrsaldo','recno_sd2'];
    protected $guarded = ['id'];
    protected $table = 'bi_faturamento_divergente';
    protected $primaryKey = 'id';

    //Processa e insere dados a partir dos Itens NF
    //Recebe como paramero o ult
    public static function processaItensNF() {
        $counter = 0;

        $query = DB::connection('protheus')->table('SD2010')
            ->selectRaw("
                RTRIM(D2_FILIAL) AS filial, 
                RTRIM(D2_PEDIDO) AS pedido, 
                RTRIM(D2_DOC) AS notafiscal, 
                RTRIM(A1_COD) AS codcliente, 
                RTRIM(A1_LOJA) AS loja, 
                RTRIM(A1_NOME) AS cliente, 
                RTRIM(A3_NOME) AS vendedor, 
                IIF(A1_SATIV1 = '000001', 'Público', 'Privado') AS segmento, 
                RTRIM(D2_COD) AS codproduto, 
                RTRIM(D2_LOCAL) AS armazem, 
                RTRIM(D2_EMISSAO) AS emissao, 
                CAST(SUM(D2_QUANT) AS INT) AS qtd_faturada, 
                MAX(SD2010.R_E_C_N_O_) AS recno_sd2,
                RTRIM(F2_CHVNFE) AS chavenf"
            )->join('SF2010', function($join) {
                $join->on('F2_FILIAL', 'D2_FILIAL');
                $join->on('F2_DOC', 'D2_DOC');
                $join->on('F2_SERIE', 'D2_SERIE');
                $join->on('F2_CLIENTE', 'D2_CLIENTE');
                $join->on('F2_LOJA', 'D2_LOJA');
            })->join('SA1010', function($join) {
                $join->on('A1_FILIAL', DB::raw("'01'"));
                $join->on('A1_COD', 'D2_CLIENTE');
                $join->on('A1_LOJA', 'D2_LOJA');
            })->join('SA3010', function($join) {
                $join->on('A3_FILIAL', DB::raw("'01'"));
                $join->on('A3_COD', 'F2_VEND1');
            })->join('SF4010', function($join){
                $join->on('F4_FILIAL', DB::raw("'01'"));
                $join->on('F4_CODIGO', 'D2_TES');
                $join->on('SF4010.D_E_L_E_T_', '<>', DB::raw("'*'"));
            })->whereRaw("D2_LOCAL = '01' AND SD2010.D_E_L_E_T_ <> '*' AND F4_ESTOQUE = 'S'");

        if (!$ultimo_recno = BIFaturamentoDivergente::max('recno_sd2')) {
            $query->whereRaw("CAST(D2_EMISSAO AS DATE) >= '2021-01-01' AND CAST(D2_EMISSAO AS DATE) < CAST(GETDATE() AS DATE)");
        } else {
            $query->whereRaw("R_E_C_N_O_ > $ultimo_recno ");
        }
        $query->groupByRaw("D2_FILIAL, D2_PEDIDO, D2_DOC, D2_LOCAL, A3_NOME, A1_COD, A1_LOJA, A1_NOME, A1_SATIV1, D2_COD, D2_EMISSAO, F2_CHVNFE ");
        $query->orderBy('SD2010.R_E_C_N_O_');
        foreach ($query->cursor() as $result) {
            $item = (array)$result;
            //Pedido
            $dadosped = DB::connection('protheus')->table('SC6010')->where(['C6_FILIAL' => $result->filial, 'C6_NUM' => $result->pedido, 'C6_PRODUTO' => $result->codproduto, 'C6_NOTA' => $result->notafiscal])
                ->whereRaw("D_E_L_E_T_ <> '*'")
                ->selectRaw("SUM(C6_QTDVEN) as qtd_pedido, AVG(C6_PRCVEN) as vlr_unit")->get();
            $item['qtd_pedido'] =intval( @$dadosped[0]->qtd_pedido ?? 0);
            $item['vlr_unit'] = intval(@$dadosped[0]->vlr_unit ?? 0);
            //Spark
            $item['qtd_coletada'] = BIFaturamentoDivergente::getQtdColetada($result->chavenf, $result->codproduto);
            //
            unset($item['chavenf']);
            $item['saldo'] = $item['qtd_coletada'] - $item['qtd_faturada'];
            $item['vlrsaldo'] = $item['saldo'] * $item['vlr_unit'];
            DB::table('bi_faturamento_divergente')->insert($item);
        }
    }

    public static function getQtdColetada($chavenf, $produto) {
        $query = " select
                        sum(lp2.amountpicked) as qtd_coletada
                    from los_customerorder lc
                    join los_pickingorder lp on lp.customerordernumber = lc.number
                    join los_pickingpos lp2 on lp2.pickingorder_id = lp.id
                    join mywms_itemdata mi on mi.id = lp2.itemdata_id 
                    where lp2.state = 600 and lc.externalid = '{$chavenf}' and mi.item_nr = '{$produto}'
        ";
        $result = DB::connection('spark')->select(DB::raw($query));
        return intval(@$result[0]->qtd_coletada ?? 0);
    }
}