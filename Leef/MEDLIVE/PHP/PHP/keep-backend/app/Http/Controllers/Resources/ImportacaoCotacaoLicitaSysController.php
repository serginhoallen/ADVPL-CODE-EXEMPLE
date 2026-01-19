<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;
use App\Imports\LicCotacaoLicitaSysImport;
use Maatwebsite\Excel\Facades\Excel;
use App\Models\CotacaoLicitaSys;
use App\Models\CotacaoMedlive;
use App\Models\LicitacaoProdutos;
use PDF;
use Carbon\Carbon;


class ImportacaoCotacaoLicitaSysController extends ResourceController {
    protected $model = CotacaoLicitaSys::class;

    /**
     * Licitações
     * Função que recebe um arquivo Excel de cotação do LicitaSys e insere na base os registros.
     */
    public function arquivosCotacaoLicitaSys(Request $request)
    {
        $request->validate([
            'arquivo' => 'required|mimes:xls,xlsx'
        ]);
        Excel::import(new LicCotacaoLicitaSysImport, $request->file('arquivo'));
        return resposta(null, false, "Importação realizada com sucesso!");
    }

    /**
     * Licitações
     * Funcão que consulta os registros da tabela cotacao_licitasys e licitacao_produtos conforme o idlicitasys informado como parâmetro.
     */
    public function getCotacoesLicitaSys(Request $request) {
        $request->validate([
            'idlicitasys' => 'required|exists:cotacao_licitasys,idlicitasys',
        ]);
        $itens = CotacaoLicitaSys::where('idlicitasys', $request->idlicitasys)
            ->select('cotacao_licitasys.*')
            ->whereHas('produto')
            ->get();
        $itens->transform(
            function ($item) use($request) {
                $item->casas_decimais = $request->get('casas_decimais', 2);
                $item->setAppends(['valor_minimo','valor_inicial']);
                $item->prazo_edital = date("d/m/Y H:i:s", strtotime($item->prazo_edital));
                $item->dthr_certame = date("d/m/Y H:i:s", strtotime($item->dthr_certame));
                $item->valor_total_max = floatval($item->valor_inicial) * intval($item->quantidade);
                $item->valor_total_min = floatval($item->valor_minimo) * intval($item->quantidade);
                return $item;
            });
        return resposta($itens);
    }

    /**
     * Licitações
     * Função que gera um PDF com a proposta da cotação.
     */
    public function getPdf(Request $request)
    {
        //pdf.proposta
        $pdf = PDF::loadView('pdf.proposta');
        return $pdf->download('proposta.pdf');
    }

    public function gerarCotacao(Request $request) {
        $request->validate([
            'decimais' => 'required|numeric',
            'itens' => 'required|array',
            'credenciados' => 'required|array'
        ]);
        $num_cotacao = CotacaoMedlive::where('idlicitasys', $request->itens[0]['idlicitasys'])->max('cotacao');
        $num_cotacao++;
        foreach ($request->itens as $i) {
            $item = $i;
            //Aplicação de regras de preferencia
            $cotacao = CotacaoLicitaSys::find($item['idcotacao_licitasys']);
            if ($produto = LicitacaoProdutos::where('codigo', $item['codigo_substituto'] ?? $item['codigo_produto'])->first()) {
                $produtoDef = $produto->aplicaPreferencia($item['regiao'], $request->credenciados);
                if ($produtoDef->codigo != $item['codigo_produto']) {
                    $item['produto'] = $produtoDef->toArray();
                    $item['codigo_substituto'] = $produtoDef->codigo;
                    $cotacao->codigo_produto = $produtoDef->codigo;
                    $cotacao->setAppends(['valor_minimo','valor_inicial']);
                    $item['valor_total_max'] = floatval($cotacao->valor_inicial) * intval($cotacao->quantidade);
                    $item['valor_total_min'] = floatval($cotacao->valor_minimo) * intval($cotacao->quantidade);
                }
            }
            CotacaoMedlive::create([
                'cliente' => $item['licitador'],
                'cnpj' => $item['cnpj'],
                'uf' => $item['regiao'],
                'processo' => $item['numero_edital'],
                'data_lancamento' => Carbon::createFromFormat('d/m/Y H:i:s', $item['prazo_edital']),
                'data_disputa' => Carbon::createFromFormat('d/m/Y H:i:s', $item['dthr_certame']),
                'numero_casas_decimais' => $request->decimais,
                'modalidade' => $item['modalidade'],
                'url' => $item['url_site'],
                'preco_venda' => 0,
                'empresa' => @$item['produto']['filial'],
                'lote' => $item['lote'],
                'item' => $item['item'],
                'qtde' => intval($item['quantidade']),
                'codigo' => @$item['codigo_substituto'] ?? $item['codigo_produto'],
                'descritivo' => @$item['produto']['descricao'] ?? $item['descricao'],
                'valor_compra' => @$item['produto']['compra'],
                'mc' => intval(@$item['produto']['mc']),
                'valor_referencia' => floatval($item['preco_ref_unitario']),
                'valor_inicial' => floatval($item['valor_inicial']),
                'valor_total_max' => floatval($item['valor_inicial']) * intval($item['quantidade']),
                'valor_minimo' => floatval($item['valor_minimo']),
                'valor_total_min' => floatval($item['valor_minimo']) * intval($item['quantidade']),
                'codigo_original' => $item['codigo_produto'],
                'cotacao' => $num_cotacao,
                'idlicitasys' => $item['idlicitasys']
            ]);
        }
        return resposta(null, false, 'Cotação gerada com sucesso!');
    }

    public function recalcularProduto(Request $request) {
        $request->validate([
            'idcotacao_licitasys' => 'required|exists:cotacao_licitasys,idcotacao_licitasys'
        ]);
        $cotacao = CotacaoLicitaSys::find($request->idcotacao_licitasys, 'cotacao_licitasys.*');
        $cotacao->mc = $request->get('mc', null);
        $cotacao->codigo_produto = $request->get('codigo_substituto', $cotacao->codigo_produto);
        $cotacao->casas_decimais = $request->get('casas_decimais', 2);
        $cotacao->setAppends(['valor_minimo','valor_inicial']);
        $cotacao->prazo_edital = date("d/m/Y H:i:s", strtotime($cotacao->prazo_edital));
        $cotacao->dthr_certame = date("d/m/Y H:i:s", strtotime($cotacao->dthr_certame));
        $cotacao->valor_total_max = floatval($cotacao->valor_inicial) * intval($cotacao->quantidade);
        $cotacao->valor_total_min = floatval($cotacao->valor_minimo) * intval($cotacao->quantidade);
        return resposta($cotacao);
    }
}
