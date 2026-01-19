<?php

namespace App\Jobs;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use Illuminate\Support\Facades\Http;
use Carbon\Carbon;

use App\Models\Loja_Integrada\Produto;
use App\Models\Loja_Integrada\ProdutoIntegracao;
use App\Models\Integracao;

class IntegracaoLojaIntegradaJob implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    private $integracao;
    public $timeout = 3600;
    /**
     * Create a new job instance.
     *
     * @return void
     */
    public function __construct() {
    }

    /**
     * Execute the job.
     *
     * @return void
     */
    public function handle() {
        $this->integracao = Integracao::firstOrCreate(['origem' => 'loja_integrada', 'destino' => 'keep', 'alvo' => 'tudo'], ['ultima' => '2015-01-01']);
        $this->integrar();
        $this->integracao->ultima = date('Y-m-d H:i:s');
        $this->integracao->save();
    }

    private function integrar() {
        $atualizados = collect();
        $offset = 0;
        do {
            $response = Http::withHeaders(['Authorization' => config('lojaintegrada.credentials')])
                ->get(config('lojaintegrada.url') . 'produto', [
                    'data_modificacao__gte' => $this->integracao->ultima, 
                    'offset' => $offset
                ])->json();
            $objects = $response['objects'];
            foreach ($objects as $object) {
                $prod_temp = Produto::firstOrNew(['id_loja' => $object['id'] ]);
                $novo = $prod_temp->id ? false : true;
                $prod_temp->fill([
                    'nome' => @$object['nome'] ?? '',
                    'gtin' => @$object['gtin']  ?? '',
                    'sku' => @$object['sku']  ?? '',
                    'ativo' => @$object['ativo']  ?? false,
                    'bloqueado' => @$object['bloqueado']  ?? true,
                    'removido' => @$object['removido']  ?? true,
                ]);
                $dirty = $prod_temp->getDirty();    
                $prod_temp->save();
                $this->registraTracker($prod_temp->id, $novo, $dirty, true);
                //-----//
                $this->dimensoes($prod_temp);
                $this->precos($prod_temp);
                $this->estoques($prod_temp);
                
                if (!empty($prod_temp->gtin)) {
                    $atualizados->push($prod_temp);
                } 
            }
            $offset += 20;
        } while (count($objects) > 0);
        $this->consultaremedios($atualizados);
    }

    private function dimensoes(Produto $produto) {
        $response = Http::withHeaders(['Authorization' => config('lojaintegrada.credentials')])->get(config('lojaintegrada.url') . 'produto/' . $produto->id_loja, [ 'descricao_completa' => 0 ])->json();
        $produto->altura = @$response['altura'];
        $produto->largura = @$response['largura'];
        $produto->profundidade = @$response['profundidade'];
        $produto->peso = @$response['peso'];
        $dirty = $produto->getDirty(); 
        $produto->save();
        $this->registraTracker($produto->id, false, $dirty, true, 'Dimensões');
    }

    private function precos(Produto $produto) {
        $response = Http::withHeaders(['Authorization' => config('lojaintegrada.credentials')])->get(config('lojaintegrada.url') . 'produto_preco/' . $produto->id_loja)->json();
        $produto->preco_cheio = @$response['cheio'];
        $produto->preco_promo = @$response['promocional'];
        $dirty = $produto->getDirty(); 
        $produto->save();
        $this->registraTracker($produto->id, false, $dirty, true, 'Preços');
    }

    private function estoques(Produto $produto) {
        $response = Http::withHeaders(['Authorization' => config('lojaintegrada.credentials')])->get(config('lojaintegrada.url') . 'produto_estoque/' . $produto->id_loja)->json();
        $produto->quantidade = @$response['quantidade'];
        $produto->quantidade_disponivel = @$response['quantidade_disponivel'];
        $produto->quantidade_reservada = @$response['quantidade_reservada'];
        $dirty = $produto->getDirty();
        $produto->save();
        $this->registraTracker($produto->id, false, $dirty, true, 'Estoques');
    }

    private function consultaremedios($produtos) {
        $bodies = collect();
        foreach ($produtos as $produto) {
            if ($produto->ativo && !$produto->bloqueado && !$produto->removido && $produto->quantidade_disponivel > 0 && $produto->gtin <> '') {
                $bodies->push([
                    'sku' => $produto->gtin,
                    'price' => $produto->preco_cheio,
                    'stock' => $produto->quantidade_disponivel
                ]);
            //Remover da loja
            } else {
                $bodies->push([
                    'sku' => trim($produto->gtin),
                    'price' => 0,
                    'stock' => 0
                ]);
            }
        }
        if ($bodies->count() > 0) {
            $response = Http::retry(3, 2000)->withHeaders([
                'Authorization' => config('consultaremedios.token'),
                'Content-Type' => 'application/json'])
                ->patch(config('consultaremedios.url') . 'store/products', [
                    'items' => $bodies->toArray()
                ])->json();
            //Registra no tracker
            $produtos->each(function ($item, $key) use($bodies, $response) {
                $msg = count($response) == 0 ? 'Envio ao CR OK' : 'Falha ao tentar encaminhar ao CR';
                $this->registraTracker($item->id, false, $bodies[$key], true, $msg);
            });
        }
    }

    private function registraTracker($idproduto, bool $novo, $body, $sucesso, $mensagem = '') {
        if (!$novo && (count($body) == 0 || $body == '')) {
            return;
        }
        $body = is_array($body) ? json_encode($body) : $body;
        $descricao = $novo ? 'Cadastrado no Integrador' : 'Atualizado';
        ProdutoIntegracao::create([
            'idproduto' => $idproduto,
            'datahora' => date('Y-m-d H:i:s'),
            'descricao' => $descricao,
            'body' => $body,
            'sucesso' => $sucesso,
            'mensagem' => $mensagem
        ]);
    }
}
