<?php

namespace App\Jobs;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use Illuminate\Support\Arr;
use Illuminate\Support\Facades\Storage;
use DB;

use App\Models\Protheus\SC5;
use App\Models\Protheus\SB1;
use App\Models\Protheus\SUA;
use App\Models\Protheus\SUB;
use App\Models\Protheus\SA1;
use App\Models\Protheus\SUS;
use App\Models\Pharmalink\Pedido;
use App\Models\Pharmalink\PedidoItem;

class IntegracaoPharmalinkJob implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    private $acao;

    public $tries = 1;
    public $timeout = 900;

    /**
     * Create a new job instance.
     *
     * @return void
     */
    public function __construct($acao = null) {
        $this->acao = $acao;
    }

    /**
     * Execute the job.
     *
     * @return void
     */
    public function handle() {
        switch ($this->acao) {
            case 'sincronizar':
                $this->baixarArquivos();
                $this->gravarPedidos();
                break;
            case 'preenchePedido':
                $this->preenchePedidoProtheus();
                break;
            case 'retornaPedido':
                $this->geraArqPedido();
                break;
            case 'retornaNota':
                $this->geraArqNota();
                break;
            default:
                # code...
                break;
        }
        // $this->baixarArquivos();
        // $this->lerPedido('app/pharmalink/pedidos/SDZ07752236000123_000000000000001_20200624122201.TXT');
        // return $this->geraArqPedido();
        //return $this->gravarPedidos();
        // return $this->geraArqNota('1215');
        // return $this->geraArqCancelamento();
        // return $this->geraArqNaoAtendimento();
    }

    /** Baixaarquivos de integraçãoda pasta Envio do FTP e salva localmente */
    private function baixarArquivos() {
        try {
            $config = config('filesystems.disks.ftp_pharmalink');
            $conn_id = ftp_connect($config['host']);
            $login_result = ftp_login($conn_id, $config['username'], $config['password']);
            $i = ftp_pasv($conn_id, true);
            $arquivos = ftp_nlist($conn_id, 'Envio');
            foreach ($arquivos as $arquivo) {
                Storage::put("pharmalink/pedidos/$arquivo", '');
                ftp_get($conn_id, storage_path("app/pharmalink/pedidos/$arquivo"), "Envio/$arquivo");
                ftp_rename($conn_id, "Envio/$arquivo", "Lidos/$arquivo");
            }
        } catch (\Exception $ex) {
            if ($conn_id) {
                ftp_close($conn_id);
            }
            throw new \Exception($ex->getMessage());
        }
    }

    /** Lê pedidos da pasta e registra no banco */
    private function gravarPedidos() {
        $files = Storage::files('pharmalink/pedidos');
        foreach ($files as $file) {
            $filename = Arr::last(explode(DIRECTORY_SEPARATOR, $file));
            $pedidoPHL = $this->lerPedido($file);
            $pedido = new Pedido;
            $pedido->fill($pedidoPHL['comprador']);
            $pedido->fill($pedidoPHL['numeros']);
            $pedido->fill($pedidoPHL['forma_pagto']);
            $pedido->fill($pedidoPHL['datas']);
            $pedido->fill($pedidoPHL['totais']);
            if (Pedido::where('numeroPedidoPharmaLink', $pedido->numeroPedidoPharmaLink)->first()) {
                Storage::delete('pharmalink/lidos/'.$filename);
                Storage::move($file, 'pharmalink/lidos/'.$filename);
                continue;
            }
            if (trim($pedido->controleProjeto == '')) {
                $pedido->controleProjeto = substr($filename, 0, 3);
            }
            $pedido->save();
            foreach ($pedidoPHL['itens'] as $item) {
               $pedItem = new PedidoItem($item);
               $pedItem->fill($item);
               $pedItem->idpedido = $pedido->id;
               $pedItem->save();
            }
            $pedido->leitura = date('Y-m-d H:i:s');
            $pedido->save();

            Storage::delete('pharmalink/lidos/'.$filename);
            Storage::move($file, 'pharmalink/lidos/'.$filename);
        }
    }

    private function lerPedido($path) {
        $pedido = [];
        $file = fopen(storage_path('app/' . $path), 'r');
        if ($file) {
            while (($linha = fgets($file)) !== false) {
                $tipo = substr($linha, 0, 2);
                switch ($tipo) {
                    case '01':
                        $pedido['comprador'] = $this->lerLinhaTipo1Pedido($linha);
                        break;
                    case '02':
                        $pedido['numeros'] = $this->lerLinhaTipo2Pedido($linha);
                        break;
                    case '03':
                        $pedido['forma_pagto'] = $this->lerLinhaTipo3Pedido($linha);
                        break;
                    case '04':
                        $pedido['datas'] = $this->lerLinhaTipo4Pedido($linha);
                        break;
                    case '05':
                        $pedido['itens'][] = $this->lerLinhaTipo5Pedido($linha);
                        break;
                    case '06':
                        $pedido['totais'] = $this->lerLinhaTipo6Pedido($linha);
                        break;
                }
            }
        }
        return $pedido;
    }

    private function lerLinhaTipo1Pedido($linha) {
        $resultado = [];
        $resultado['tipoLinha'] = getInfoArqMagnetico($linha, 0, 2);
        $resultado['verLayout'] = getInfoArqMagnetico($linha, 2, 3);
        $resultado['cnpjPedido'] = getInfoArqMagnetico($linha, 5, 14);
        $resultado['cnpjEntrega'] = getInfoArqMagnetico($linha, 19, 14);
        $resultado['faturamento'] = getInfoArqMagnetico($linha, 33, 2, 'N');
        $resultado['tipoPedido'] = getInfoArqMagnetico($linha, 35, 2, 'N');
        $resultado['origem'] = getInfoArqMagnetico($linha, 37, 6);
        $resultado['controleProjeto'] = str_replace(['0','1','2','3','4','5','6','7','8','9'], '', getInfoArqMagnetico($linha, 43, 4));
        return $resultado;
    }

    private function lerLinhaTipo2Pedido($linha) {
        $resultado = [];
        $resultado['tipoLinha'] = getInfoArqMagnetico($linha, 0, 2);
        $resultado['codigoProjeto'] = getInfoArqMagnetico($linha, 2, 3);
        $resultado['numeroPedidoPharmaLink'] = getInfoArqMagnetico($linha, 5, 10, 'N');
        $resultado['numeroPedidoEletronico'] = getInfoArqMagnetico($linha, 15, 10, 'N');
        $resultado['numeroPedidoCliente'] = getInfoArqMagnetico($linha, 25, 15);
        $resultado['cnpjDistribuidor'] = getInfoArqMagnetico($linha, 40, 14);
        return $resultado;
    }

    private function lerLinhaTipo3Pedido($linha) {
        $resultado = [];
        $resultado['tipoLinha'] = getInfoArqMagnetico($linha, 0, 2);
        $resultado['tipoPagamento'] = getInfoArqMagnetico($linha, 2, 2);
        $resultado['codigoPrazoDeterminado'] = getInfoArqMagnetico($linha, 4, 4);
        $resultado['numeroDiasPrazo'] = getInfoArqMagnetico($linha, 8, 3, 'N');
        $resultado['numeroPedidoPrincipal'] = getInfoArqMagnetico($linha, 11, 10, 'N');
        return $resultado;
    }

    private function lerLinhaTipo4Pedido($linha) {
        $resultado = [];
        $resultado['tipoLinha'] = getInfoArqMagnetico($linha, 0, 2);
        $resultado['dtGeraPedidoPDV'] = getInfoArqMagnetico($linha, 2, 8, 'D');
        $resultado['hrGeraPedidoPDV'] = getInfoArqMagnetico($linha, 10, 6, 'H');
        $resultado['dtGeraPedidoPLK'] = getInfoArqMagnetico($linha, 16, 8, 'D');
        $resultado['hrGeraPedidoPLK'] = getInfoArqMagnetico($linha, 24, 6, 'H');
        $resultado['dtEnvioArquivoPLK'] = getInfoArqMagnetico($linha, 30, 8, 'D');
        $resultado['hrEnvioArquivoPLK'] = getInfoArqMagnetico($linha, 38, 6, 'H');
        $resultado['dtFaturamentoPedido'] = getInfoArqMagnetico($linha, 44, 8, 'D');
        return $resultado;
    }

    private function lerLinhaTipo5Pedido($linha) {
        $resultado = [];
        $resultado['tipoLinha'] = getInfoArqMagnetico($linha, 0, 2);
        $resultado['ean'] = getInfoArqMagnetico($linha, 2, 13);
        $resultado['codProdPLK'] = getInfoArqMagnetico($linha, 15, 13);
        $resultado['codProdDist'] = getInfoArqMagnetico($linha, 28, 13);
        $resultado['quantidadePedida'] = getInfoArqMagnetico($linha, 41, 10, 'N');
        $resultado['tipoEmbalagem'] = getInfoArqMagnetico($linha, 51, 3);
        $resultado['tipoDesconto'] = getInfoArqMagnetico($linha, 54, 1);
        $resultado['desconto'] = getInfoArqMagnetico($linha, 55, 5, 'N', 2);
        $resultado['valorBrutoUnit'] = getInfoArqMagnetico($linha, 60, 8, 'N', 2);
        $resultado['valorDescUnit'] = getInfoArqMagnetico($linha, 68, 8, 'N', 2);
        $resultado['valorLiquidoUnit'] = getInfoArqMagnetico($linha, 76, 8, 'N', 2);
        return $resultado;
    }

    private function lerLinhaTipo6Pedido($linha) {
        $resultado = [];
        $resultado['tipoLinha'] = getInfoArqMagnetico($linha, 0, 2);
        $resultado['qtdeLinhasDeItens'] = getInfoArqMagnetico($linha, 2, 5, 'N');
        $resultado['somaUnidades'] = getInfoArqMagnetico($linha, 7, 15, 'N');
        $resultado['valorBrutoPedido '] = getInfoArqMagnetico($linha, 22, 10, 'N', 2);
        $resultado['valorLiquidoPedido '] = getInfoArqMagnetico($linha, 32, 10, 'N', 2);
        return $resultado;
    }

    private function geraArqPedido($pedido = null) {
        $pedidos = Pedido::whereNull('retorno')->whereNotNull('pedidoProtheus')->get();

        foreach($pedidos as $pedido) {
            $pedidoProtheus = SC5::where('C5_NUM', $pedido->pedidoProtheus)->with('SC6.SB1','SA1')->first();
            if ($pedidoProtheus) {
                $linha01 = $linha02 = $linha03 = $linha04 = $linha05 = "";
                /* Linha 01 - dados do pedido*/
                setInfoArqMagnetico($linha01, '01', 2); //tipoLinha
                setInfoArqMagnetico($linha01, '32', 3); //verLayout
                setInfoArqMagnetico($linha01, $pedidoProtheus->SA1->A1_CGC, 14); //cnpjpedido
                setInfoArqMagnetico($linha01, $pedidoProtheus->SA1->A1_CGC, 14); //cnpjEntrega
                setInfoArqMagnetico($linha01, $pedido->origem, 5); //Origem;
                setInfoArqMagnetico($linha01, $pedido->controleProjeto, 4); //controleProjeto
                setInfoArqMagnetico($linha01, 0, 30, 'N'); //Filler 
                /** Linha 02 - dados do pedido e faturamento */
                setInfoArqMagnetico($linha02, '02', 2); //tipoLinha
                setInfoArqMagnetico($linha02, $pedido->codigoProjeto, 3); //codigoProjeto
                setInfoArqMagnetico($linha02, intval($pedido->numeroPedidoPharmaLink), 10, 'N'); //numeroPedidoPharmalink
                setInfoArqMagnetico($linha02, $pedidoProtheus->C5_NUM, 15); //numeroPedidoCliente
                setInfoArqMagnetico($linha02, '07752236000123', 14);  //CNPJ distribuidor
                setInfoArqMagnetico($linha02, 0, 28, 'N'); //Filler 
                /** Linha 03 - Datas de retorno */
                setInfoArqMagnetico($linha03, '03', 2); //tipoLinha
                setInfoArqMagnetico($linha03, date('Y-m-d'), 8, 'D'); //dtGeraRetornoDist
                setInfoArqMagnetico($linha03, date('H:i:s'), 4, 'H', 'dmY', 'Hi'); //hrGeraRetornoDist
                setInfoArqMagnetico($linha03, date('Y-m-d'), 8, 'D'); //dtRecPedido
                setInfoArqMagnetico($linha03, date('H:i:s'), 4, 'H', 'dmY', 'Hi'); //hrRecPedido
                setInfoArqMagnetico($linha03, date('Y-m-d'), 8, 'D'); //dtFaturamentoPedido
                setInfoArqMagnetico($linha03, 0, 38, 'N'); //Filler 
                /* Linha 04 - Itens */
                $qtdAtendidos = 0;
                $qtdNaoAtendidos = 0;
                $linhasTemp = [];
                foreach($pedido->itens as $item) {
                    $linhaTemp = "";
                    $itemProtheus = $pedidoProtheus->SC6->filter(function($i) use($item){
                        return $i->SB1->B1_CODGTIN == $item->ean;
                    })->first();

                    $sb1 = @$itemProtheus->produto;
                    $quantidade = $sb1 ? $sb1->converterQuantidade(true, floatval(@$itemProtheus->C6_QTDVEN ?? 0)) : 0;

                    setInfoArqMagnetico($linhaTemp, '04', 2); //tipoLinha
                    setInfoArqMagnetico($linhaTemp, $item->ean, 14, 'N'); //ean
                    setInfoArqMagnetico($linhaTemp, $item->codProdPLK, 14); //codProdPLK 
                    setInfoArqMagnetico($linhaTemp, $item->codProdDist, 14); //codProdDist 
                    setInfoArqMagnetico($linhaTemp, $quantidade, 10, 'N'); //quantidadeAtendida
                    setInfoArqMagnetico($linhaTemp, $item->quantidadePedida - $quantidade, 10, 'N'); //quantidadeNaoAtendida  
                    setInfoArqMagnetico($linhaTemp, $item->tipoEmbalagem, 3); //tipoEmbalagem
                    setInfoArqMagnetico($linhaTemp, $sb1 ? intval($item->motivo) : 5, 3, 'N'); //motivoRecusa 
                    setInfoArqMagnetico($linhaTemp, $item->motivo ? ($item->quantidadePedida - $quantidade > 0 && intval(@$itemProtheus->C6_QTDVEN) > 0 ? '02' : '03') : ($sb1 ? '01' : '03'), 2, 'N'); //statuItem  
                    array_push($linhasTemp, $linhaTemp);
                    $qtdAtendidos += intval($quantidade);
                    $qtdNaoAtendidos += ($item->quantidadePedida - $quantidade);

                    $item->qtdAtendida = intval(@$itemProtheus->C6_QTDVEN);
                    $item->save();
                }
                $linha04 = implode(PHP_EOL, $linhasTemp);
                /** Linha 5 - Verificadores e somatizadores */
                setInfoArqMagnetico($linha05, '05', 2); //tipoLinha
                setInfoArqMagnetico($linha05, $pedido->itens->count(), 5, 'N'); //qtdeLinhasDeItens 
                setInfoArqMagnetico($linha05, $qtdAtendidos, 15, 'N'); //qtdeLinhasDeItens 
                setInfoArqMagnetico($linha05, $qtdNaoAtendidos, 15, 'N'); //qtdeLinhasDeItens 
                setInfoArqMagnetico($linha05, 0, 35, 'N'); //Filler 

                $nome = $pedido->controleProjeto . '07752236000123P' . str_pad($pedido->numeroPedidoPharmaLink, 10, '0', STR_PAD_LEFT) . 'D' . date('YmdHis') . ".RET";
                Storage::disk('ftp_pharmalink')->put("Retorno/$nome", $linha01 . PHP_EOL . $linha02 . PHP_EOL . $linha03 . PHP_EOL . $linha04 . PHP_EOL . $linha05 . PHP_EOL);
            }

            $pedido->retorno = date('Y-m-d H:i:s');
            $pedido->save();
        }
    }

    private function geraArqNota() {
        //Pedidos ainda sem nota serão verificados, caso tenham nota será gerado retorno de nota
        $pedidos = Pedido::whereNull('notaProtheus')->whereNotNull(['leitura','retorno','pedidoProtheus'])->get();
        //
        foreach($pedidos as $pedido) {
            $pedidoProtheus = SC5::where(['C5_FILIAL' => '0101', 'C5_NUM' => $pedido->pedidoProtheus])->with('itensnota')->first();
            $notas = $pedidoProtheus->itensnota->groupBy(function($q){
                return $q->D2_DOC . $q->D2_SERIE;
            });
            foreach ($notas as $nota => $itens) {
                $linha01 = $linha02 = $linha03 = $linha04 = "";
                /* Linha 01 - Cabeçalho da Nota*/
                setInfoArqMagnetico($linha01, '01', 2); //tipoLinha
                setInfoArqMagnetico($linha01, $pedido->verLayout, 3); //verLayout
                setInfoArqMagnetico($linha01, $itens[0]->D2_DOC, 9, 'N'); //numeroNF
                setInfoArqMagnetico($linha01, $itens[0]->D2_SERIE, 3); //serieNF
                setInfoArqMagnetico($linha01, '1', 2); //tipoNF
                setInfoArqMagnetico($linha01, $pedido->codigoPrazoDeterminado, 4); //codigoPrazoDeterminado
                setInfoArqMagnetico($linha01, count($notas), 2, 'N'); //qtdeNFPedido
                setInfoArqMagnetico($linha01, $pedido->cnpjPedido, 14); //cnpjPedido
                setInfoArqMagnetico($linha01, $pedido->cnpjEntrega, 14); //cnpjEntrega
                setInfoArqMagnetico($linha01, $pedido->cnpjDistribuidor, 14); //cnpjDistribuidor
                setInfoArqMagnetico($linha01, $pedido->controleProjeto, 4); //controleProjeto
                setInfoArqMagnetico($linha01, $pedido->codigoProjeto, 3); //codigoProjeto
                setInfoArqMagnetico($linha01, $pedido->numeroPedidoPharmaLink, 10, 'N'); //numeroPedidoPharmaLink
                setInfoArqMagnetico($linha01, $pedidoProtheus->C5_NUM, 15); //numeroPedidoCliente
                setInfoArqMagnetico($linha01, $itens[0]->nota->F2_CHVNFE, 50); //Chave_NFE
                setInfoArqMagnetico($linha01, 0, 2, 'N'); //Filler 
                /* Linha 02 - Datas da Nota*/
                setInfoArqMagnetico($linha02, '02', 2); //tipoLinha
                setInfoArqMagnetico($linha02, $itens[0]->nota->F2_EMISSAO, 8, 'D'); //dtFaturamentoPed
                setInfoArqMagnetico($linha02, $itens[0]->nota->F2_EMISSAO, 8, 'D'); //dtGerNF
                setInfoArqMagnetico($linha02, $itens[0]->nota->F2_HORA, 4, 'H', 'dmY', 'Hi'); //hrGerNF
                setInfoArqMagnetico($linha02, $itens[0]->nota->F2_EMISSAO, 8, 'D'); //dtSaidaMerc
                setInfoArqMagnetico($linha02, $itens[0]->nota->F2_HORA, 4, 'H', 'dmY', 'Hi'); //hrSaidaMerc
                setInfoArqMagnetico($linha02, $itens[0]->nota->F2_EMISSAO, 8, 'D'); //dtEmissNF
                setInfoArqMagnetico($linha02, $itens[0]->nota->F2_HORA, 4, 'H', 'dmY', 'Hi'); //hrEmissNF
                setInfoArqMagnetico($linha02, $itens[0]->nota->F2_VALBRUT, 8, 'N', null, null, 2); //valorTotal
                setInfoArqMagnetico($linha02, $itens[0]->nota->F2_DESCONT, 8, 'N', null, null, 2); //valorTotalDesc
                setInfoArqMagnetico($linha02, $itens[0]->nota->F2_VALMERC, 8, 'N', null, null, 2); //valorTotalLiq
                setInfoArqMagnetico($linha02, $itens[0]->nota->F2_VALFAT, 8, 'N', null, null, 2); //valorTotalEncarg
                setInfoArqMagnetico($linha02, $itens[0]->nota->F2_FRETE, 8, 'N', null, null, 2); //valorTotalFrete
                setInfoArqMagnetico($linha02, $itens[0]->nota->F2_BASEICM, 8, 'N', null, null, 2); //valorBaseICMS
                setInfoArqMagnetico($linha02, $itens[0]->nota->F2_VALICM, 8, 'N', null, null, 2); //valorTotalBaseICMS
                setInfoArqMagnetico($linha02, $itens[0]->nota->F2_BASEICM, 8, 'N', null, null, 2); //valorBaseICMS_ST
                setInfoArqMagnetico($linha02, $itens[0]->nota->F2_ICMSRET, 8, 'N', null, null, 2); //valorTotalBaseICMS_ST
                setInfoArqMagnetico($linha02, $itens[0]->nota->F2_BASEICM, 8, 'N', null, null, 2); //valorBaseICMS_RT            
                setInfoArqMagnetico($linha02, $itens[0]->nota->F2_ICMSRET, 8, 'N', null, null, 2); //valorTotalBaseICMS_RT            
                setInfoArqMagnetico($linha02, $itens[0]->nota->F2_BASEIPI, 8, 'N', null, null, 2); //valorBaseIPI
                setInfoArqMagnetico($linha02, $itens[0]->nota->F2_VALIPI, 8, 'N', null, null, 2); //Valor_Total_IPI
                setInfoArqMagnetico($linha02, 0, 1, 'N'); //Filler 
                /** Linha 03 - Itens */
                $qtdAtendidos = 0;
                $linhasTemp = [];
                foreach($itens as $item) {
                    $linhaTemp = "";
                    setInfoArqMagnetico($linhaTemp, '03', 2); //tipoLinha
                    setInfoArqMagnetico($linhaTemp, $item->produto->B1_CODGTIN, 14, 'N'); //ean
                    setInfoArqMagnetico($linhaTemp, $pedido->codProdPLK, 14); //codProdPLK 
                    setInfoArqMagnetico($linhaTemp, $item->D2_COD, 14); //codProdPLK 
                    setInfoArqMagnetico($linhaTemp, $item->D2_QUANT, 10, 'N'); //quantidadeFaturada 
                    setInfoArqMagnetico($linhaTemp, $item->D2_UM, 3); //tipoEmbalagem
                    setInfoArqMagnetico($linhaTemp, $item->D2_DESC, 5, 'N', null, null, 2); //descontoComercial 
                    setInfoArqMagnetico($linhaTemp, $item->D2_DESC, 5, 'N', null, null, 2); //descontoFinanceiro  
                    setInfoArqMagnetico($linhaTemp, $item->D2_DESC, 5, 'N', null, null, 2); //descontoTotal 
                    setInfoArqMagnetico($linhaTemp, $item->D2_VALBRUT, 8, 'N', null, null, 2); //valorBrutoUnit
                    setInfoArqMagnetico($linhaTemp, $item->D2_DESC / $item->D2_QUANT, 8, 'N', null, null, 2); //valorDescontoUnit
                    setInfoArqMagnetico($linhaTemp, $item->D2_VALBRUT, 8, 'N', null, null, 2); //valorLiquidoUnit  
                    setInfoArqMagnetico($linhaTemp, $item->D2_VALBRUT, 8, 'N', null, null, 2); //valorBrutoLinha 
                    setInfoArqMagnetico($linhaTemp, $item->D2_VALBRUT, 8, 'N', null, null, 2); //valorLiquidoLinha 
                    setInfoArqMagnetico($linhaTemp, '', 3); //motivo 
                    setInfoArqMagnetico($linhaTemp, 0, 36, 'N'); //Filler 
                    array_push($linhasTemp, $linhaTemp);
                    $qtdAtendidos += $item->C6_QTDVEN;
                    $qtdNaoAtendidos = 0;
                }
                $linha03 = implode(PHP_EOL, $linhasTemp);
                /** Linha 04 - Somadores */
                setInfoArqMagnetico($linha04, '04', 2); //tipoLinha
                setInfoArqMagnetico($linha04, count($linhasTemp), 5, 'N'); //qtdeItens 
                setInfoArqMagnetico($linha04, $itens->SUM('D2_QUANT'), 15, 'N'); //qtdeItens 
                setInfoArqMagnetico($linha04, 0, 129, 'N'); //Filler 
    
                $nome = $pedido->controleProjeto . '07752236000123P' . str_pad($pedido->numeroPedidoPharmaLink, 10, '0', STR_PAD_LEFT) . 'D' . date('YmdHis') . ".NOT";
                // Storage::put('astellas/'.$nome, $linha01 . PHP_EOL . $linha02 . PHP_EOL . $linha03 . PHP_EOL . $linha04 . PHP_EOL);
                Storage::disk('ftp_pharmalink')->put("Retorno/$nome", $linha01 . PHP_EOL . $linha02 . PHP_EOL . $linha03 . PHP_EOL . $linha04 . PHP_EOL);

                $pedido->notaProtheus = $nota;
                $pedido->save();
            }
        }
    }

    private function montaNomeArq($pedido, $ext = 'RET') {
        return $pedido->controleProjeto . '07752236000123P' . $pedido->C5_NUM . 'D' . date('YmdHi') . ".$ext";
    }

    private function geraArqCancelamento() {
        $cancelados = Pedido::whereNull('env_cancelamento')->whereHas('itens', function($q) {
                $q->where('cancelado', true);
        })->get();

        foreach ($cancelados as $pedido) {
            $linha01 = $linha02 = $linha03 = $linha04 = $linha05 = "";

            setInfoArqMagnetico($linha01, 1, 1, 'N'); //Tipo do registro
            setInfoArqMagnetico($linha01, $pedido->cnpjDistribuidor, 14); //CNPJ do CD
            setInfoArqMagnetico($linha01, 'CAN', 3); //Tipo de Ação 
            setInfoArqMagnetico($linha01, 0, 8, 'N'); //Filler 

            setInfoArqMagnetico($linha02, 2, 1, 'N'); //Tipo do registro
            setInfoArqMagnetico($linha02, $pedido->cnpjPedido, 14); //CNPJ do Cliente
            setInfoArqMagnetico($linha02, 0, 11, 'N'); //Filler 

            setInfoArqMagnetico($linha03, 3, 1, 'N'); //Tipo do registro
            setInfoArqMagnetico($linha03, $pedido->numeroPedidoPharmaLink, 15, 'N'); //Número do pedido gerado pelo lab
            setInfoArqMagnetico($linha03, 0, 10, 'N'); //Filler 

            $linhasTemp = [];
            foreach ($pedido->itens as $item) {
                if (!boolval($item->cancelado)) continue;

                $linhaTemp = '';
                setInfoArqMagnetico($linhaTemp, 4, 1, 'N'); //Tipo do registro
                setInfoArqMagnetico($linhaTemp, $item->ean, 15, 'N'); //EAN do Produto
                setInfoArqMagnetico($linhaTemp, $item->quantidadePedida, 8, 'N'); //Quantidade
                setInfoArqMagnetico($linhaTemp, 1, 2, 'N'); //Motivo 
                array_push($linhasTemp, $linhaTemp);
            }
            $linha04 = implode(PHP_EOL, $linhasTemp);

            setInfoArqMagnetico($linha05, 5, 1, 'N'); //Tipo do registro
            setInfoArqMagnetico($linha05, date('dmY'), 8); //Data da geração do arquivo
            setInfoArqMagnetico($linha05, date('His'), 6); //Hora da geração do arquivo
            setInfoArqMagnetico($linha05, 0, 11, 'N'); //Filler 

            $nome = "{$pedido->controleProjeto}07752236000123_". date('YmdHis') . ".CAN";
            Storage::disk('ftp_pharmalink')->put("Retorno/$nome", $linha01 . PHP_EOL . $linha02 . PHP_EOL . $linha03 . PHP_EOL . $linha04 . PHP_EOL . $linha05 . PHP_EOL);

            $pedido->env_cancelamento = date('Y-m-d H:i:s');
            $pedido->save();
        }
    }

    /**
     * Converter em Cotação
     * $dados = vw_pedidos_pharmalink + itens
     */
    public function converterEmCotacao($dados = null) {
        $pedido = Pedido::find($dados['id']);
        $forms_itens = [];
        foreach ($dados['itens'] as $item) {
            $item_original = PedidoItem::find($item['id']);
            if ($item['recno_sb1'] && !$item['motivo'] && $produto = SB1::find($item['recno_sb1'])) {
                    array_push($forms_itens, $item);
            } else {
                $item_original->qtdAtendida = 0;
                $item_original->motivo = '01';
                $item_original->save();
            }
        }
        if (count($forms_itens) == 0) {
            $this->geraArqNaoAtendimento();
        } else {
            return Pedido::converterCotacao($pedido, $forms_itens);
        }
    }

    public function geraArqNaoAtendimento(Pedido $pedido = null) {
        if ($pedido) {
            $pedidos = [$pedido];
        } else {
            $pedidos = Pedido::whereNull('retorno')->whereHas('itens', function($q) {
                $q->where('qtdAtendida', 0);
                $q->where('cancelado', false);
            })->get();
        }
        foreach ($pedidos as $pedido) {
            $linha01 = $linha02 = $linha03 = $linha04 = $linha05 = "";
            /* Linha 01 - dados do pedido*/
            setInfoArqMagnetico($linha01, '01', 2); //tipoLinha
            setInfoArqMagnetico($linha01, '32', 3); //verLayout
            setInfoArqMagnetico($linha01, $pedido->cnpjEntrega, 14); //cnpjpedido
            setInfoArqMagnetico($linha01, $pedido->cnpjEntrega, 14); //cnpjEntrega
            setInfoArqMagnetico($linha01, $pedido->origem, 5); //Origem;
            setInfoArqMagnetico($linha01, $pedido->controleProjeto, 4); //controleProjeto
            setInfoArqMagnetico($linha01, 0, 30, 'N'); //Filler 
            /** Linha 02 - dados do pedido e faturamento */
            setInfoArqMagnetico($linha02, '02', 2); //tipoLinha
            setInfoArqMagnetico($linha02, $pedido->codigoProjeto, 3); //codigoProjeto
            setInfoArqMagnetico($linha02, $pedido->numeroPedidoPharmaLink, 10, 'N'); //numeroPedidoPharmalink
            setInfoArqMagnetico($linha02, '', 15); //numeroPedidoCliente
            setInfoArqMagnetico($linha02, '07752236000123', 14);  //CNPJ distribuidor
            setInfoArqMagnetico($linha02, 0, 28, 'N'); //Filler 
            /** Linha 03 - Datas de retorno */
            setInfoArqMagnetico($linha03, '03', 2); //tipoLinha
            setInfoArqMagnetico($linha03, date('Y-m-d'), 8, 'D'); //dtGeraRetornoDist
            setInfoArqMagnetico($linha03, date('H:i:s'), 4, 'H', 'dmY', 'Hi'); //hrGeraRetornoDist
            setInfoArqMagnetico($linha03, date('Y-m-d'), 8, 'D'); //dtRecPedido
            setInfoArqMagnetico($linha03, date('H:i:s'), 4, 'H', 'dmY', 'Hi'); //hrRecPedido
            setInfoArqMagnetico($linha03, date('Y-m-d'), 8, 'D'); //dtFaturamentoPedido
            setInfoArqMagnetico($linha03, 0, 38, 'N'); //Filler 
            /* Linha 04 - Itens */
            $qtdAtendidos = 0;
            $qtdNaoAtendidos = 0;
            $linhasTemp = [];
            foreach($pedido->itens as $item) {
                $linhaTemp = "";
                setInfoArqMagnetico($linhaTemp, '04', 2); //tipoLinha
                setInfoArqMagnetico($linhaTemp, $item->ean, 14, 'N'); //ean
                setInfoArqMagnetico($linhaTemp, $item->codProdPLK, 14); //codProdPLK 
                setInfoArqMagnetico($linhaTemp, $item->codProdDist, 14); //codProdPLK 
                setInfoArqMagnetico($linhaTemp, $item->qtdAtendida, 10, 'N'); //quantidadeAtendida
                setInfoArqMagnetico($linhaTemp, $item->quantidadePedida - $item->qtdAtendida, 10, 'N'); //quantidadeNaoAtendida  
                setInfoArqMagnetico($linhaTemp, '', 3); //tipoEmbalagem
                setInfoArqMagnetico($linhaTemp, $item->motivo, 3, 'N'); //motivoRecusa 
                setInfoArqMagnetico($linhaTemp, '03', 2, 'N'); //statuItem  
                array_push($linhasTemp, $linhaTemp);
                $qtdAtendidos += $item->qtdAtendida;
                $qtdNaoAtendidos += ($item->quantidadePedida - $item->qtdAtendida);
            }
            $linha04 = implode(PHP_EOL, $linhasTemp);
            /** Linha 5 - Verificadores e somatizadores */
            setInfoArqMagnetico($linha05, '05', 2); //tipoLinha
            setInfoArqMagnetico($linha05, $pedido->itens->count(), 5, 'N'); //qtdeLinhasDeItens 
            setInfoArqMagnetico($linha05, $qtdAtendidos, 15, 'N'); //qtdeLinhasDeItens 
            setInfoArqMagnetico($linha05, $qtdNaoAtendidos, 15, 'N'); //qtdeLinhasDeItens 
            setInfoArqMagnetico($linha05, 0, 35, 'N'); //Filler 
            $nome = $pedido->controleProjeto . '07752236000123P' . str_pad($pedido->numeroPedidoPharmaLink, 10, '0', STR_PAD_LEFT) . 'D' . date('YmdHis') . ".RET";
            Storage::disk('ftp_pharmalink')->put("Retorno/$nome", $linha01 . PHP_EOL . $linha02 . PHP_EOL . $linha03 . PHP_EOL . $linha04 . PHP_EOL . $linha05 . PHP_EOL);

            $pedido->retorno = date('Y-m-d H:i:s');
            $pedido->save();
        }
        return true;
    }

    private function preenchePedidoProtheus() {
        $pedidos = Pedido::whereNull(['retorno','pedidoProtheus'])->whereNotNull('cotacaoProtheus')->get();
        foreach ($pedidos as $pedido) {
            $item = SUB::where('UB_NUM', $pedido->cotacaoProtheus)->where('UB_NUMPV', '<>', '')->first();
            if (@$item->UB_NUMPV && @$item->UB_NUMPV != '') {
                $pedido->pedidoProtheus = $item->UB_NUMPV;
                $pedido->save();
            }
        }
    }
}
