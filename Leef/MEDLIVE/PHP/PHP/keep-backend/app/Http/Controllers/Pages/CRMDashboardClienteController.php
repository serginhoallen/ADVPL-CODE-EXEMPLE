<?php

namespace App\Http\Controllers\Pages;

use Illuminate\Http\Request;
use Carbon\Carbon;

use App\Models\IA\SituacaoCliente;
use App\Models\IA\Cliente;
use App\Models\IA\Recorrencia\Metrica;
use App\Models\Protheus\SZB;
use App\Models\Protheus\SA1;
use App\Models\Protheus\SE1;
use App\Models\Protheus\SD2;
use App\Models\Protheus\SF2;
use App\Models\Protheus\SUA;
use App\Models\Protheus\SUC;
use App\Models\Protheus\SC5;
use App\Models\Protheus\SU5;
use App\Models\Protheus\BI_FATURAMENTO;
use App\Models\Datasus\Estabelecimento;
use App\Models\Cobranca\Visita;
use App\Models\CRM\ProdutoEspecialidade;

class CRMDashboardClienteController extends PageController {
    /**
     * Ultimo status
     */
    public function status(Request $request) {
        $codigo = $request->get('codigo');
        $loja = $request->get('loja');
        $situacao = SituacaoCliente::whereHas('cliente', function($q) use($codigo,$loja) {
            $q->where('codigo', $codigo);
            $q->where('loja', $loja);
        })->get()->last();
        return resposta($situacao, false, 'Consulta realizada!');
    }

    /**
     * Situação Documentos
     */
    public function documentos(Request $request) {
        $codigo = $request->get('codigo');
        $loja = $request->get('loja');
        $result = [
            'situacao' => 'Regular',
            'documentos' => []
        ];
        foreach(SZB::where(['ZB_CODIGO' => $codigo, 'ZB_LOJA' => $loja])->cursor() as $doc) {
            $validade = Carbon::createFromFormat('Ymd', $doc->ZB_DTVALID);
            if ($validade->lt(Carbon::now())){
                $result['situacao'] = 'Irregular';
            }
            array_push($result['documentos'], [
                'descricao' => $doc->tipoDocumento->ZC_DESCRI,
                'validade' => $validade->format('Y-m-d')
            ]);
        }
        return resposta($result, false, 'Consulta realizada');
    }

    /**
     * Credito CLiente
     */
    public function credito(Request $request) {
        $codigo = $request->get('codigo');
        $loja = $request->get('loja');
        if ($cliente = SA1::where(['A1_COD' => $codigo, 'A1_LOJA' => $loja])->first(['A1_COD','A1_LOJA','A1_LC','A1_SALPED','A1_ATR'])){
            $titulos = SE1::where(['E1_CLIENTE' => $codigo, 'E1_LOJA' => $loja])->where('E1_SALDO', '>', 0)->get();
            $limite = $cliente->A1_LC - $titulos->sum('E1_SALDO');
            $disponivel = $cliente->A1_SALPED;
            $hoje = Carbon::now();
            $vencidos = $titulos->filter(function($t) use($hoje){
                return $hoje->gt(Carbon::createFromTimestamp(strtotime($t->E1_VENCREA)));
            });
            $avencer = $titulos->filter(function($t) use($hoje){
                return $hoje->lte(Carbon::createFromTimestamp(strtotime($t->E1_VENCREA)));
            });
            return resposta([
                'limite' => $limite, 
                'disponivel' => $disponivel, 
                'situacao' => ($cliente->A1_ATR > 0 ? 'Pendente' : 'Regular'),
                'avencer' => $avencer->sum('E1_SALDO'),
                'vencido' => $vencidos->sum('E1_SALDO'),
                'total_devedor' => $titulos->sum('E1_SALDO')
            ], false, 'Consulta realizada');
        } 
        return resposta(null, true, 'Cliente não encontrado!');
    }

    /**
     * Recorrencia
     */
    public function recorrencia(Request $request) {
        $codigo = $request->get('codigo');
        $loja = $request->get('loja');
        $tabela = $request->get('tabela');
        $idcliente = Cliente::where(['codigo' => $codigo, 'loja' => $loja])->first()->idcliente;
        $result = ['ultima' => '', 'ticket' => 0, 'sugestao_contato' => '', 'perfil' => ''];
        $recorrencia = Metrica::where('idcliente', $idcliente)->get();
        if ($tabela) {
            $recorrencia->load('produto');
            $result = $recorrencia->map(function($item) {
                $item->dsc_prod = $item->produto->descricao;
                return $item;
            });
        } else {
            $recorrencia = $recorrencia->last();
            $result = [
                'ultima' => $recorrencia->ult_compra,
                'perfil' => $recorrencia->perfil,
                'ticket' => $recorrencia->ticket_medio,
                'qtd_media' => $recorrencia->qtd_media,
                'media_compras_mes' => $recorrencia->freq_compras_mes,
                'sugestao' => $recorrencia->sugestaoContato()
            ];
            //PME
            $titulos = SE1::where(['E1_CLIENTE' => $codigo, 'E1_LOJA' => $loja])
                ->where('E1_SALDO', '>', 0)
                ->select('E1_CLIENTE','E1_LOJA')
                ->PME()->first();
            $result['pmre'] = $titulos ? $titulos->PMRE : 0;
            $result['pmc'] = $titulos ? $titulos->PMC: 0;
        }
        return resposta($result, false, 'Consulta realizada');
    }

    /**
     * Desempenho
     */
    public function desempenho(Request $request) {
        $codigo = $request->get('codigo');
        $loja = $request->get('loja');
        $dataini = Carbon::now()->subMonths(4);
        if ($request->get('tipo') == 'analitico') {
            $notas = SF2::where(['F2_CLIENTE' => $codigo, 'F2_LOJA' => $loja])->select('F2_DOC','F2_EMISSAO','F2_FRETE','F2_VALBRUT','F2_VEND1')->with('vendedor:A3_COD,A3_NOME')->get();
            return resposta($notas->transform(function($item){
                return [ 'numero' => $item->F2_DOC, 'emissao' => $item->F2_EMISSAO, 'frete' => $item->F2_FRETE, 'valor' => $item->F2_VALBRUT, 'vendedor' => @$item->vendedor->A3_NOME ];
            }), false, 'Consulta realizada');
        }
        $itens = SD2::where('D2_EMISSAO', '>', $dataini->format('Ymd'))->where(['D2_CLIENTE' => $codigo, 'D2_LOJA' => $loja])->vendasMes()->get();
        return resposta($itens->transform(function($item){
                return [
                    'mes' => substr($item->MES, 4, 2) . '/' . substr($item->MES, 0, 4),
                    'valor' => floatval($item->VALOR)
                ];
            }), false, 'Consulta realizada!');
    }

    /**
     * Vendas por Classe
     */
    public function vendasClasse(Request $request) {
        $codigo = $request->get('codigo');
        $loja = $request->get('loja');
        $vendas = SD2::where(['D2_CLIENTE' => $codigo, 'D2_LOJA' => $loja])->agruparClasse($request->get('tipo', 'sintetico'))->get();
        return resposta($vendas->transform(function($item) {
            return [ 'nome' => $item->DESCRICAO, 'area' => floatval($item->VALOR) ];
        }), false, 'Consulta realizada!');
    }

    /**
     * Leitos do cliente
     */
    public function leitos(Request $request) {
        $codigo = $request->get('codigo');
        $loja = $request->get('loja');
        if ($cliente = SA1::where(['A1_COD' => $codigo, 'A1_LOJA' => $loja])->first()) {
            if ($estabelecimento = Estabelecimento::where('cnpj', $cliente->A1_CGC)->orWhere('cnpj_mantedora', $cliente->A1_CGC)->first()) {
                $leitos = [];
                foreach ($estabelecimento->leitos as $leito) {
                    array_push($leitos, [
                        'especialidade' => $leito->tipoLeito->descricao,
                        'total' => $leito->qtd_existente,
                        'particular' => $leito->qtd_existente - $leito->qtd_sus,
                        'sus' => $leito->qtd_sus
                    ]);
                }
                return resposta($leitos, false, 'Consulta realizada');
            }
            return resposta([], false, 'Não encontrado no Datasus');
        }
        return resposta(null, true, 'Cliente não encontrado!');
    }   

    /**
     * Produtos Faturados
     */
    public function produtosFaturados(Request $request) {
        $codigo = $request->get('codigo');
        $loja = $request->get('loja');
        $consulta = BI_FATURAMENTO::where(['CodCliente' => $codigo, 'Loja' => $loja]);
        if ($produto = $request->get('produto', false)) {
            $consulta->where('CodProduto', $produto)->select('CodProduto','Produto','Qtde','VlrUnitario','Faturamento','UltimaCompra','DataEmissao','NF');
        } else {
            $consulta->agrupaProdutos();
        }
        $produtosFat = $consulta->get();
        return resposta($produtosFat, false, 'Consulta realizada');
    } 
    
    /**
     * Ultimas Cotações
     */
    public function ultimasCotacoes(Request $request) {
        $codigo = $request->get('codigo');
        $loja = $request->get('loja');
        $dtini = Carbon::now()->subMonth(6);
        $cotacoes = SUA::where(['UA_CLIENTE' => $codigo, 'UA_LOJA' => $loja])
            ->whereDate('UA_EMISSAO', '>', $dtini)
            ->select('UA_DTLIM','UA_NUM','UA_STATUS','UA_CLIENTE','UA_LOJA','UA_EMISSAO','UA_ESTC','UA_FRETE')
            ->totais()
            ->groupBy('UA_DTLIM','UA_NUM','UA_STATUS','UA_CLIENTE','UA_LOJA','UA_EMISSAO','UA_ESTC','UA_FRETE')
            ->orderByDesc('UA_EMISSAO')
            ->get();
        return resposta($cotacoes, false, 'Consulta realizada');
    }

    /**
     * Cotação detalhada
     */
    public function cotacaoDet(Request $request) {
        $codigo = $request->get('codigo');
        $loja = $request->get('loja');
        $cotacao = $request->get('cotacao');
        $result = [];
        $cotacao = SUA::where(['UA_CLIENTE' => $codigo, 'UA_LOJA' => $loja, 'UA_NUM' => $cotacao])
            ->select('UA_NUM','UA_DTLIM','UA_MAVISO')
            ->with('itens:UB_FILIAL,UB_NUM,UB_ITEM,UB_PRODUTO,UB_UM,UB_QUANT,UB_VRUNIT,UB_VLRITEM', 'itens.produto:B1_FILIAL,B1_COD,B1_DESC')
            ->first()
            ->toArray();
        if ($cotacao) {
            $result['numero'] = $cotacao['UA_NUM'];
            $result['obs'] = $cotacao['UA_MAVISO'];
            $result['validade'] = $cotacao['UA_DTLIM'];
            $result['itens'] = [];
            foreach ($cotacao['itens'] as $item) {
                array_push($result['itens'], [
                    'sequencia' => $item['UB_ITEM'],
                    'codigo' => $item['UB_PRODUTO'],
                    'descricao' => $item['produto']['B1_DESC'],
                    'un' => $item['UB_UM'],
                    'quantidade' => floatval($item['UB_QUANT']),
                    'valor_unitario' => floatval($item['UB_VRUNIT']),
                    'total' => floatval($item['UB_VLRITEM'])
                ]);
            }
        }
        return resposta($result, false, 'Consulta realizada!');
    }

    /**
     * Chamados SAC
     */
    public function chamadosSAC(Request $request) {
        $codigo = $request->get('codigo');
        $loja = $request->get('loja');
        $result = [];
        $chamados = SUC::where(['UC_CLIENTE' => $codigo, 'UC_LOJA' => $loja])->orderByDesc('UC_DATA')->get();
        foreach($chamados as $chamado) {
            $cliente = explode(' ', trim($chamado->UC_CHAVE));
            if (count($cliente) == 2) {
                $result[] = [
                'id' => $chamado->UC_COD,
                'abertura' => $chamado->UC_DATA,
                'fim' => $chamado->UC_DTENCER,
                'status' => $chamado->UC_STATUS,
                'ocorrencia' => $chamado->UC_DESOCOR,
                'nf' => $chamado->UC_NF,
                'responsavel' => $chamado->UC_RESPONS
            ];
            }
        }
        return resposta($result, false, 'Consulta realizada!');
    }

    /**
     * Pedidos em aberto
     */
    public function pedidos(Request $request) {
        $codigo = $request->get('codigo');
        $loja = $request->get('loja');
        $results = collect();
        $dataini = Carbon::now()->subMonths(6);
        $results = collect();
        $pedidos = SC5::where(['C5_CLIENTE' => $codigo, 'C5_LOJACLI' => $loja])
            ->abertos()
            ->select('C5_FILIAL','C5_NUM', 'C5_VEND1','C5_EMISSAO', 'C5_LIBEROK', 'C5_BLQ', 'R_E_C_N_O_')
            ->where('C5_NOTA', '<>', '')
            ->whereDate('C5_EMISSAO', '>', $dataini)
            ->with('vendedor:A3_COD,A3_NOME')
            ->orderByDesc('C5_EMISSAO')
            ->get();
        foreach ($pedidos as $pedido) {
            $results->push([
                'pedido' => $pedido->C5_NUM,
                'emissao' => $pedido->C5_EMISSAO,
                'situacao' => ($pedido->C5_BLQ <> '' ? 'Bloqueado' : 'Em Aberto'),
                'vendedor' => $pedido->vendedor->A3_NOME,
                'recno' => $pedido->R_E_C_N_O_
            ]);
        }
        return resposta($results, false, 'Consulta realizada');
    }

    /**
     * Visitas
     */
    public function visitas(Request $request, $id = null) {
        $codigo = $request->get('codigo');
        $loja = $request->get('loja');
        $dataini = Carbon::now()->subMonth(6);
        $visitas = Visita::where(['VIS002_CLIENTE' => $codigo, 'VIS002_LOJA' => $loja])
            ->whereDate('VIS002_DATA', '>', $dataini)
            ->get();
        return resposta($visitas->transform(function($visita) {
            return [
                'data' => $visita->VIS002_DATA,
                'visitado' => $visita->VIS002_VISITADO,
                'relato' => $visita->VIS002_RELATO,
                'tipo' => $visita->tipo_desc,
                'perguntas' => [
                    ['descricao' => 'Quais os formadores de opinião visitados?', 'resposta' => $visita->VIS002_PERG1],
                    ['descricao' => 'Quem iremos contatar na próxima visita?', 'resposta' => $visita->VIS002_PERG2],
                    ['descricao' => 'Quais os produtos trabalhados na visita?', 'resposta' => $visita->VIS002_PERG3],
                    ['descricao' => 'Algum deles necessita de padronização ou trabalho técnico?', 'resposta' => $visita->VIS002_PERG4],
                    ['descricao' => 'A Medlive está entre os fornecedores top 5?', 'resposta' => $visita->VIS002_PERG5 == 'S' ? 'Sim' : 'Não'],
                    ['descricao' => 'Que produtos estamos perdendo e a que preço?', 'resposta' => $visita->VIS002_PERG6],
                    ['descricao' => 'Como reverter as situações que necessitam de uma ação rápida e focada em resultado?', 'resposta' => $visita->VIS002_PERG7],
                    ['descricao' => 'Quais as oportunidades latentes?', 'resposta' => $visita->VIS002_PERG8],
                ]
                ];
        }), false, 'Consulta realizada');
    }

    /**
     * Contatos
     */
    public function contatos(Request $request) {
        $codigo = $request->get('codigo');
        $loja = $request->get('loja');
        return resposta(SU5::where(['U5_CLIENTE' => $codigo, 'U5_LOJA' => $loja])
            ->select('U5_CONTAT','U5_END','U5_BAIRRO','U5_MUN','U5_EST', 'U5_DDD','U5_FCOM1','U5_EMAIL')
            ->get(), false, 'Consulta realizada');
    }

    /**
     * Potencial de vendas
     */
    public function potencialVendas(Request $request) {
        $codigo = $request->get('codigo');
        $loja = $request->get('loja');
        $result = collect();
        if ($cliente = SA1::where(['A1_COD' => $codigo, 'A1_LOJA' => $loja])->first()) {
            if ($estabelecimento = Estabelecimento::where('cnpj', $cliente->A1_CGC)->orWhere('cnpj_mantedora', $cliente->A1_CGC)->first()) {
                foreach ($estabelecimento->leitos as $leito) {
                    //Procura no crm_produtos_especialidade
                    $produtos = ProdutoEspecialidade::whereHas('especialidade', function($q) use ($leito, $codigo, $loja) {
                        $q->where('descricao', $leito->tipoLeito->descricao);
                    })->get();
                    foreach($produtos as $produto) {
                        $comprou = SD2::where(['D2_CLIENTE' => $codigo, 'D2_LOJA' => $loja, 'D2_COD' => $produto->codigo_protheus])->first();
                        $result->push([
                            'produto' => $produto->descricao,
                            'especialidade' => $produto->especialidade->descricao,
                            'comprou' => $comprou ? 'Sim' : 'Não'
                        ]);
                    }
                }
                return resposta($result, false, 'Consulta realizada');
            }
            return resposta([], false, 'Não encontrado no Datasus');
        }
        return resposta(null, true, 'Cliente não encontrado!');
    }
}