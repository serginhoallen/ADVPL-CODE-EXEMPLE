<?php

namespace App\Http\Controllers\Pages;

use Illuminate\Http\Request;
use App\Models\Protheus\SC5;
use App\Models\Protheus\SC6;
use App\Models\Protheus\SA1;
use App\Models\Protheus\SA3;
use App\Models\Protheus\SUC;
use App\Models\Protheus\SE1;
use App\Models\Protheus\SF2;
use App\Models\Protheus\BI_FATURAMENTO;
use App\Models\IA\SituacaoCliente;
use App\Models\IA\SituacaoClienteMes;
use App\Models\IA\Cliente;
use App\Models\CRM\VendedorMeta;
use App\Models\CRM\NucleoVendedor;
use App\Models\Datasus\Estabelecimento;
use App\Models\IA\Recorrencia\Metrica;
use App\Models\SAC\ChamadoSac;
use Carbon\Carbon;
use DB;

class CRMDashboardController extends PageController {

    private function buscaVendedor(Request $request) {
        $vendedores = [];
        if ($request->filled('vendedor')) {
            $vendedores = [$request->vendedor];
        } elseif ($request->filled('nucleo')) {
            $v = NucleoVendedor::where('idnucleo', $request->nucleo);
            $vendedores = $v->pluck('codigo_protheus')->toArray();
        } else {
            $vendedores = auth()->user()->vendedor ? [auth()->user()->vendedor] : [];
        }
        return $vendedores;
    }
    /**
     * Resumo Vendas, Faturamento e devoluções
     */
    public function resumoVendas(Request $request) {
        $vendedores = $this->buscaVendedor($request);
        if (count($vendedores) > 0) {
            $m = $request->filled('mes') ? Carbon::create($request->get('mes')) : Carbon::now();
            $dataini = $m->setDay(1);
            $datafim =  $request->filled('mes') ? $m->copy()->setDay($m->daysInMonth) : $dataini->copy();

            if ($request->get('tabela', false)) {
                $vendasdia = SC5::resumoVendas($dataini, $datafim, $vendedores);
                $result = [];
                foreach ($vendasdia as $venda) {
                    array_push($result, [
                        'codcliente' => $venda->cliente,
                        'loja' => $venda->loja,
                        'nome' => $venda->nome,
                        'pedido' => $venda->pedido,
                        'valor' => $venda->valor
                    ]);
                }
            } else {
                $dataini = $dataini->format('Ymd');
                $datafim = $datafim->setDay($datafim->daysInMonth)->format('Ymd');
                $faturamento = BI_FATURAMENTO::whereBetween('DataEmissao', [$dataini, $datafim])->where(function($q) use($vendedores) {
                    $q->whereIn('CodVendedorInterno', $vendedores);
                    $q->orWhereIn('CodVendedorExterno', $vendedores);
                })->sum('Faturamento');
                $devolucoes = DB::table('v_devolucao_diaria')->where(function($q) use($vendedores) {
                    $q->where('CodVendedorInterno', $vendedores);
                    $q->orWhere('CodVendedorExterno', $vendedores);
                })->sum('ValorContabil');
                $vendasdia = SC6::whereHas('SC5', function($q) use($vendedores){
                    $q->where('C5_EMISSAO', date('Ymd'));
                    $q->where(function($q) use($vendedores){
                        $q->where('C5_VEND1', $vendedores);
                        $q->orWhere('C5_VEND2', $vendedores);
                    });
                })->sum('C6_VALOR');
                $result = [
                    'vendasdia' => floatval($vendasdia),
                    'faturamentomes' => $faturamento,
                    'devolucao' => $devolucoes
                ];
            }
            return resposta($result, false, 'Consulta realizada!');
        } else {
            return resposta(null, true, 'Usuário não é vendedor');
        }
    }

    /**
     * Notas por Período
     */
    public function notasPorPeriodo(Request $request) {
        $vendedores = $this->buscaVendedor($request);
        if (count($vendedores) > 0) {
            $hoje = Carbon::now();
            $dataini = $hoje->setDay(1)->format('Ymd');
            $datafim = $hoje->setDay($hoje->daysInMonth)->format('Ymd');
            $faturamento = BI_FATURAMENTO::whereBetween('DataEmissao', [$dataini, $datafim])
                ->where(function($q) use($vendedores) {
                    $q->whereIn('CodVendedorInterno', $vendedores);
                    $q->orWhereIn('CodVendedorExterno', $vendedores);
                })
                ->select('CodCliente','Loja','Cliente','NF','Serie','DataEmissao','Faturamento')
                ->get()
                ->groupBy(function($t){
                    return $t->NF .'/'. $t->Serie;
                });
            $res = [];
            foreach ($faturamento as $nota => $itens) {
                array_push($res, [
                    'codcliente' => $itens->first()->CodCliente,
                    'loja' => $itens->first()->Loja,
                    'cliente' => $itens->first()->Cliente,
                    'nf' => $nota,
                    'emissao' => $itens->first()->DataEmissao,
                    'valor' => floatval($itens->sum('Faturamento'))
                ]);
            }
            return resposta($res, false, 'Consulta realizada!');
        } else {
            return resposta(null, true, 'Usuário não é vendedor');
        }
    }

    /**
     * Vendas por classe
     */
    public function vendasClasse(Request $request) {
        $vendedores = $this->buscaVendedor($request);
        $result = [];
        if (count($vendedores) > 0) {
            $grupos = collect(SC5::vendasClasse($vendedores));
            if ($request->get('tabela', false)) {
                $result = $grupos->transform(function($item){
                    $item->VALOR = floatval($item->VALOR);
                    return $item;
                });
            } else {
                $grupos = collect(SC5::vendasClasse($vendedores))->groupBy(function($item, $key){
                    if ($pos = strpos($item->BM_DESC, '>')) {
                        return substr($item->BM_DESC, 0,  $pos);
                    }
                    return trim($item->BM_DESC);
                });
                foreach ($grupos as $grupo => $itens) {
                    $result[] = [ 'nome' => $grupo, 'area' => intval($itens->sum('VALOR'))];
                }
            }
            return resposta($result, false, 'Consulta realizada');
        } else {
            return resposta(null, true, 'Usuário não é vendedor');
        }
    }

    /**
     * Chamados SAC
     */
    public function chamadosSAC(Request $request) {
        $vendedores = $this->buscaVendedor($request);
        $result = ChamadoSac::whereHas('cliente', function($q) use($vendedores){
            $q->whereIn('A1_VEND', $vendedores);
            $q->orWhereIn('A1_VEND2', $vendedores);
        })->whereNull('data_encerramento')->where('status','<>','Encerrado')->with([
            'cliente:A1_COD,A1_LOJA,A1_NOME,R_E_C_N_O_',
            'interacoes'
        ])->get();
        return resposta($result, false, 'Consulta realizada!');
    }

    /**
     * Notas devolução
     */
    public function notasDevolucao(Request $request) {
        $vendedores = $this->buscaVendedor($request);
        $result = ChamadoSac::whereHas('cliente', function($q) use($vendedores){
            $q->whereIn('A1_VEND', $vendedores);
            $q->orWhereIn('A1_VEND2', $vendedores);
        })->devolucoes()
            ->with('cliente:A1_FILIAL,A1_COD,A1_LOJA,A1_NOME,R_E_C_N_O_')
            ->take(10)->get();
        return resposta($result, false, 'Consulta realizada!');
    }

    /**
     * Carteira de clientes
     */
    public function carteiraClientes(Request $request) {
        $vendedores = $this->buscaVendedor($request);
        $result = [];
        if (count($vendedores) > 0) { 
            $query = SA1::whereIn('A1_VEND', $vendedores)->orWhereIn('A1_VEND2', $vendedores)->select('A1_COD', 'A1_NOME AS NOME', 'A1_CONTATO AS CONTATO', 'A1_MUN AS CIDADE', 'A1_EST AS UF', 'A1_TEL AS TELEFONE', 'A1_LOJA', 'SA1010.R_E_C_N_O_')
                ->vendedorExterno()
                ->situacao($request->get('mes'))
                ->get();
            return resposta($query, false, 'Consulta realizada!');
        } else {
            return resposta(null, true, 'Usuário não é vendedor');
        }
    }

    /**
     * Clientes Inativando
     */
    public function clientesInativando(Request $resquest) {
        $vendedores = $this->buscaVendedor($request);
        if (count($vendedores) > 0) { 
            $resumo = collect(SituacaoCliente::resumoPorVendedor($vendedores))->where('situacao', 'Inativando')->values();
            return resposta($resumo, false, 'Consulta realizada!');
        } else {
            return resposta(null, true, 'Usuário não é vendedor');
        }
    }

    /**
     * Situação CLientes
     */
    public function situacaoClientes(Request $request) {
        $vendedores = $this->buscaVendedor($request);
        $results = [];
        if (count($vendedores) > 0) {
            $m = $request->filled('mes') ? Carbon::create($request->get('mes')) : Carbon::now();
            $dataini = $m->setDay(1)->format('Y-m-d');
            $historico = collect(SituacaoClienteMes::historicoPorVendedor($vendedores))->groupBy('mes');
            foreach ($historico as $mes => $metricas) {
                $results[] = [
                    'mes' => Carbon::create($mes)->shortLocaleMonth,
                    'cadastrado' => intval(@$metricas->firstWhere('situacao', 'Cadastrado')->contador ?? 0),
                    'novo' => intval(@$metricas->firstWhere('situacao', 'Novo')->contador ?? 0),
                    'ativo' => intval(@$metricas->firstWhere('situacao', 'Ativo')->contador ?? 0),
                    'inativando' => intval(@$metricas->firstWhere('situacao', 'Inativando')->contador ?? 0),
                    'inativo' => intval(@$metricas->firstWhere('situacao', 'Inativo')->contador ?? 0),
                    'reativado' => intval(@$metricas->firstWhere('situacao', 'Reativado')->contador ?? 0),
                    'bloqueado' => intval(@$metricas->firstWhere('situacao', 'Bloqueado')->contado ?? 0)
                ];
            }
            return resposta($results, false, 'Consulta realizada!');
        } else {
            return resposta(null, true, 'Usuário não é vendedor');
        }
    }

    /**
     * Desempenho Vendas
     */
    public function desempenhoVendas(Request $request) {
        $vendedores = $this->buscaVendedor($request);
        $results = collect();
        if (count($vendedores) > 0) {
            if ($request->get('tabela', false)) {
                $hoje = Carbon::now();
                $pedidosDia = SC5::where('C5_EMISSAO', $hoje->format('Ymd'))
                    ->where(function($q) use($vendedores) {
                        $q->whereIn('C5_VEND1', $vendedores);
                        $q->orWhereIn('C5_VEND2', $vendedores);
                    })  
                    ->select('C5_FILIAL','C5_NUM','C5_EMISSAO','C5_CLIENTE','C5_LOJACLI')
                    ->with(['SA1' => function($q) {
                        $q->select('A1_COD','A1_LOJA','A1_NOME');
                    }, 'SC6' => function($q){
                        $q->select('C6_FILIAL','C6_NUM','C6_VALOR');
                    }])->get();
                foreach ($pedidosDia as $pedido) {
                    $results->push([
                        'pedido' => $pedido->C5_NUM,
                        'cliente' => $pedido->C5_CLIENTE,
                        'loja' => $pedido->C5_LOJACLI,
                        'nome' => $pedido->SA1->A1_NOME,
                        'valor' => $pedido->SC6->sum('C6_VALOR')
                    ]);
                }
                return resposta($results, false, 'Consulta realizada!');
            } else {
                $metas = VendedorMeta::whereIn('codigo_protheus', $vendedores)->get();
                $vendas = collect(SC6::desempenhoVendedorDia($vendedores, $request->get('filtro')))->groupBy(function($item){
                    return $item->DIA;
                });
                foreach ($vendas as $dia => $pedidos) {
                    //if (Carbon::create($dia)->dayOfWeek == 1) {
                        $results->push([
                            'data' => $dia,
                            'meta' => (intval(@$metas->where('periodo', Carbon::create($dia)->format('Y-m-01'))->sum('meta') / 20) ?? 0),
                            'vendas' => intval($pedidos->sum('TOTAL'))                    
                        ]);
                    //}
                }
                return resposta($results, false, 'Consulta realizada!');
            }
        } else {
            return resposta(null, true, 'Usuário não é vendedor');
        }
    }

    /**
     * PME
     */
    public function PME(Request $request) {
        $vendedores = $this->buscaVendedor($request);
        $count = 0;
        if (count($vendedores) > 0) {
            $tabela = $request->get('tabela', false);
            $titulos = SE1::where(['E1_FILIAL' => '0101', 'E1_TIPO' => 'NF'])->where('E1_BAIXA', '<>', '')->where(function($q) use($vendedores) {
                $q->whereIn('E1_VEND1', $vendedores);
                $q->orWhereIn('E1_VEND2', $vendedores);
            });
            if ($tabela) {
                $results = [];
                $results = $titulos->select(['E1_CLIENTE','E1_LOJA','E1_EMISSAO','E1_BAIXA','E1_VENCREA'])->with('SA1:A1_COD,A1_LOJA,A1_NOME')->PME()->get();
                $results->transform(function($item){
                    return [
                        'codigo' => $item->E1_CLIENTE,
                        'loja' => $item->E1_LOJA,
                        'nome' => $item->SA1->A1_NOME,
                        'emissao' => $item->E1_EMISSAO,
                        'vecto' => $item->E1_VENCREA,
                        'baixa' => $item->E1_BAIXA,
                        'pmre' => $item->PMRE,
                        'pmc' => $item->PMC
                    ];
                });
            } else {
                $registro = $titulos->select(['E1_VEND1'])->PME()->first();
                $results = [
                    'pmre' => $registro ? $registro->PMRE : 0,
                    'pmc' => $registro? $registro->PMC : 0
                ];
            }
            return resposta($results, false, 'Consulta realizada!');
        } else {
            return resposta(null, true, 'Usuário não é vendedor');
        }
    }

    /**
     * Potencial de leitos
     */
    public function potencialLeitos(Request $request) {
        $vendedores = $this->buscaVendedor($request);
        $results = collect();
        if (count($vendedores) > 0) {
            $estabelecimentos = Estabelecimento::potencial($vendedores);
            return resposta($estabelecimentos, false, 'Consulta realizada!');
        } else {
            return resposta(null, true, 'Usuário não é vendedor');
        }
    }

    /**
     * Recorrencia dos clientes
     */
    public function recorrencia(Request $request) {
        $usuario = auth()->user();
        $vendedores = $this->buscaVendedor($request);
        $results = collect();
        if ((count($vendedores) > 0) || $usuario->nivel == 'G') {
            if ($usuario->nivel == 'G') {
                $metricas = Metrica::query();

                if($consultor = $request->get('vendedor')) {
                    $metricas = $metricas->where('idvendedor', "=", $consultor);
                }  
                
            } else {
                $metricas = Metrica::whereHas('vendedor', function($query) use ($vendedores){
                    $query->whereIn('codigo', $vendedores);
                });
            }
            if (($idcliente = $request->get('idcliente')) && $idproduto = $request->get('idproduto')) {
                $metricas->where(['idcliente' => $idcliente, 'idproduto' => $idproduto]);
            }   

            if($cliente = $request->get('cliente')) {
                $metricas->whereHas('cliente', function($q) use ($cliente){
                    $cliente = strtoupper($cliente);
                    $q->where('nome', 'like', "%$cliente%")->orWhere('codigo', 'like', "%$cliente%");
                });
            }

            if($produto = $request->get('produto')) {
                $metricas->whereHas('produto', function($q) use ($produto){
                    $produto = strtoupper($produto);
                    $q->where('descricao', 'like', "%$produto%")->orWhere('codigo', 'like', "%$produto%");
                });
            }
               
            if($perfil = $request->get('perfil')) {
                $metricas = $metricas->where('perfil', "=", $perfil);
            }  
            
            if($fabricante = $request->get('fabricante')) {
                $metricas = $metricas->where('idfabricante', "=", $fabricante);
            }  
            
            if ($onco = $request->get('onco')) {
                $metricas->whereHas('produto', function($query){
                    $query->whereIn('codigo', ['11726','10154','10176','02306','02307','10779','02308','02309','02310','02311','11960','10553','09978','OL 09978','09977','OL 09977','11560','11560P','01402','01403','01404','03840','03841','03844','04609','04610','09495','09496','10219','10246','10330','10331','10332','10333','10334','10335','10357','10463','10464','11029','11031','11036','11076','11076C','11101','11101','11487','11487','11488','11560','11628','11647','11655','11655C','11874','11874','11903','12138','12210',]);
                });             
            }         
            
            
            
            if (!$tabela = $request->get('tabela')) {
                $metricas->apenasUltimaCompra();
            }           
            $metricas = $metricas->paginate($request->get('perpage', 30));
            
            foreach ($metricas as $item) {
                if($prox_contato = $request->get('prox_contato')){
                    if ($item->sugestaoContato() != $prox_contato){
                        continue;
                    }
                }

                $item->ultimaCompra();
                $item->status();

                $results->push([
                    'codprod' => $item->produto->codigo,
                    'codcliente' => $item->cliente->codigo,
                    'loja' => $item->cliente->loja,
                    'idcliente' => $item->idcliente,
                    'idproduto' => $item->idproduto,
                    'cliente' => $item->cliente->nome,
                    'produto' => $item->produto->descricao,
                    'consultor' => $item->vendedor->nome,
                    'data' => $item->data,
                    'ult_vlr' => floatval($item->ult_vlr_unit),
                    'ult_qtd' => intval($item->ult_qtd),
                    'perfil' => $item->perfil,
                    'prox_contato' => $item->sugestaoContato(),
                    'status' => $item->status,
                    'telefone' => $item->cliente->telefone
                ]);
            }
            $metricas->setCollection($results);
            return resposta($metricas, false, 'Consulta realizada');
        } else {
            return resposta(null, true, 'Usuário não é vendedor');
        }
    }



}