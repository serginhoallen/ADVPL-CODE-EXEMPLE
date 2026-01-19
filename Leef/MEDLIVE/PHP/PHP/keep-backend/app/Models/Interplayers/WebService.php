<?php

namespace App\Models\Interplayers;

use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;
use Cache;
use Carbon\Carbon;

class WebService {
    private $baseUrl;
    private $usuario;
    private $senha;
    
    /**
     * Construtor
     */
    public function __construct() {
        $this->baseUrl = config('interplayers.host');
        $this->usuario = config('interplayers.usuario');
        $this->senha = config('interplayers.senha');
    }

    /**
     * Refaz Login na plataforma caso necessário
     */
    private function refreshToken() {
        Log::channel('pfizer')->info('Renovando Token de acesso.');

        $tokenData = Cache::get('auth_interplayers', []);
        if (count($tokenData) > 0) {
            $dados = $tokenData['token'];
            $validade = Carbon::create($tokenData['validade']);
        } else {
            $dados = null;
            $validade = Carbon::create('2000-01-01');
        }
        $now = Carbon::now();

        if ($now->gt($validade)) {
            $response = Http::post($this->baseUrl . 'auth', [
                "UserLogin" => $this->usuario,
                "Password" => $this->senha
            ]);
            $response->throw();
            if ($response->successful()) {
                $response = $response->json();
                Cache::put('auth_interplayers', [
                    'token' => $response['data']['token'],
                    'validade' => $response['data']['expiresDate']
                ]);
                return $response['data']['token'];
            } else {
                throw new \Exception('Erro ao gerar token');
            }
        } else {
            return $tokenData['token'];
        }
    }


    /**
     * Envio de Pré-Pedido
     * $body: Exemplo: 
     * [
     *   {
     *       "CnpjCliente": "string",
     *       "Distribuidores": [
     *         {
     *           "CNPJ": "string",
     *           "Ordem": 0
     *         }
     *       ],
     *       "Data": "2021-06-01T14:06:03.061Z",
     *       "DataProgramada": "2021-06-01T14:06:03.061Z",
     *       "NumeroPedidoErp": "string",
     *       "NumeroPedidoCliente": "string",
     *       "Itens": [
     *         {
     *           "Ean": "string",
     *           "Quantidade": 0,
     *           "Preco": 0,
     *           "Desconto": 0,
     *           "Lote": "string"
     *         }
     *       ]
     *   }
     * ]
     * $response: Dados retornados ou null
     */
    public function prePedido($body) {
        Log::channel('pfizer')->info('Enviando pré-pedido:' . json_encode($body));
        $token = $this->refreshToken();
        $response = Http::withToken($token)->post($this->baseUrl . 'pre-pedidos', $body);
        $response->throw();
        if ($response->successful()) {
            $response = $response->json();
            Log::channel('pfizer')->info('Retorno pré-pedido:' . json_encode($response));
            if ($response['success']) {
                return $response;
            } else {
                Log::channel('pfizer')->error('Erro ao enviar pré-pedido:' . json_encode($response['Errors']));
                return null;
            }
        }
    }

    /**
     * Retorna da pfizer uma página de pedidos
     * Retorno:
     * [
     *       {
     *           "CnpjCliente": "string",
     *           "CNPJDistribuidor": "string",
     *           "Data": "2021-06-01T14:39:21.080Z",
     *           "DataProgramada": "2021-06-01T14:39:21.080Z",
     *           "NumeroPedidoErp": "string",
     *           "NumeroPedidoCliente": "string",
     *           "NumeroPedidoPortal": 0,
     *           "Itens": [
     *           {
     *               "Ean": "string",
     *               "Quantidade": 0,
     *               "Preco": 0,
     *               "Desconto": 0,
     *               "Lote": "string",
     *               "ErroProcessamento": "string"
     *           }
     *           ],
     *           "Status": "string",
     *           "ErroProcessamento": "string"
     *       }
     *   ]
     */
    public function pedidos() {
        Log::channel('pfizer')->info('Retornando pedidos');
        $token = $this->refreshToken();
        $response = Http::withToken($token)->get($this->baseUrl . 'pedidos/1');
        $response->throw();
        if ($response->successful()) {
            return $response->json();
        } else {
            Log::channel('pfizer')->error('Erro ao retornar pedidos:' . json_encode($response));
            return null; 
        }
    }

    /**
     * Retorna um pedido específico da pfizer
     * Retorno:
     * {
     *     "CnpjCliente": "string",
     *     "CNPJDistribuidor": "string",
     *     "Data": "2021-06-01T14:39:21.080Z",
     *     "DataProgramada": "2021-06-01T14:39:21.080Z",
     *     "NumeroPedidoErp": "string",
     *     "NumeroPedidoCliente": "string",
     *     "NumeroPedidoPortal": 0,
     *     "Itens": [
     *     {
     *         "Ean": "string",
     *         "Quantidade": 0,
     *         "Preco": 0,
     *         "Desconto": 0,
     *         "Lote": "string",
     *         "ErroProcessamento": "string"
     *     }
     *     ],
     *     "Status": "string",
     *     "ErroProcessamento": "string"
     * }
     */
    public function pedido($pedido) {
        Log::channel('pfizer')->info('Retornando pedidos');
        $token = $this->refreshToken();
        $response = Http::withToken($token)->get($this->baseUrl . 'pedido/' . $pedido);
        $response->throw();
        if ($response->successful()) {
            return $response->json();
        } else {
            Log::channel('pfizer')->error('Erro ao retornar pedido:' . json_encode($response));
            return null; 
        }
    }

    /**
     * Confirma a leitura de pedido na pfizer
     */
    public function gravaPedidosImportados($pedidoPortal) {
        $token = $this->refreshToken();
        $response = Http::withToken($token)->post($this->baseUrl . 'gravaPedidosImportados', [
            ['NumeroPedidoPortal' => $pedidoPortal]
        ]);
        if ($response->successful()) {
            Log::channel('pfizer')->info('Confirmada leitura do pedido:' . $pedidoPortal);
            return true;
        } else {
            Log::channel('pfizer')->info('Falha ao confirmar leitura do pedido: ' . $pedidoPortal);
            return false;
        }
    }

    /**
     * Retorno de atendimento
     * $body: 
     * [
     *   {
     *           "NumeroPedidoPortal": 0,
     *           "Itens": [
     *               {
     *                   "Ean": "string",
     *                   "QuantidadeAtendida": 0,
     *                   "Desconto": 0,
     *                   "Motivo": 0
     *               }
     *           ]
     *       }
     *   ]
     */
    public function retorno($body) {
        Log::channel('pfizer')->info('Enviando retorno de pedidos: ' . json_encode($body));
        $token = $this->refreshToken();
        $response = Http::withToken($token)->post($this->baseUrl . 'retorno', $body);
        $response->throw();
        if ($response->successful()) {
            $response = $response->json();
            Log::channel('pfizer')->info('Resposta retornos: ' . json_encode($response));
            if ($response['success']) {
                Log::channel('pfizer')->info('Retornos enviados/recebidos com sucesso.');
                return $response;
            } else {
                Log::channel('pfizer')->info('Falha no envio/recebimento de retornos: ' . json_encode($response));
                return null;
            }
        } else {
            Log::channel('pfizer')->info('Falha no envio/recebimento de retornos');
            return null;
        }
    }

    /**
     * Envio de Nota Fiscal para a Interplayers
     * $body:
     * 
     * [
     *   {
     *       "NumeroPedidoPortal": 0,
     *       "NumeroNotaFiscal": "string",
     *       "SerieNotaFiscal": "string",
     *       "DataEmissao": "2021-06-01T16:29:08.297Z",
     *       "DataEntrega": "2021-06-01T16:29:08.297Z",
     *       "CFOP": "string",
     *       "CNPJCliente": "string",
     *       "CNPJDistribuidor": "string",
     *       "EstadoDistribuidor": "string",
     *       "IEDistribuidor": "string",
     *       "ValorLinhasNota": 0,
     *       "ValorDescontos": 0,
     *       "ValorSeguro": 0,
     *       "ValorBaseCalculoICMS": 0,
     *       "ValorTotalICMS": 0,
     *       "ValorBaseCalculoICMSSubst": 0,
     *       "ValorTotalICMSSubst": 0,
     *       "ValorTotalIPI": 0,
     *       "ValorTotalNota": 0,
     *       "Itens": [
     *       {
     *           "EAN": "string",
     *           "UnidadeMedida": "string",
     *           "Quantidade": 0,
     *           "ValorBruto": 0,
     *           "ValorLiquido": 0,
     *           "PrecoBrutoUnitario": 0,
     *           "PrecoLiquidoUnitario": 0,
     *           "PercentualDescontoComercial": 0,
     *           "ValorDescontoComercial": 0,
     *           "AliquotaIPI": 0,
     *           "ValorUnitarioIPI": 0,
     *           "AliquotaICMS": 0,
     *           "ValorICMS": 0,
     *           "Lote": "string",
     *           "QuantidadeLote": 0,
     *           "DataValidadeLote": "2021-06-01T16:29:08.297Z"
     *       }
     *       ]
     *   }
     *  ]
     */
    public function notafiscal($body) {
        $token = $this->refreshToken();
        Log::channel('pfizer')->info('Enviando Notas Fiscais: ' . json_encode($body));
        $response = Http::withToken($token)->post($this->baseUrl . 'notafiscal', $body);
        $response->throw();
        if ($response->successful()) {
            $response = $response->json();
            if ($response['success']) {
                return $response;
            } else {
                Log::channel('pfizer')->info('Falha Notas Fiscais: ' . json_encode($response));
                return null;
            }
        } else {
            Log::channel('pfizer')->info('Falha Notas Fiscais: ' . json_encode($response));
            return null;
        }
    }


    /**
     * Cancelamento de pedido
     * $body: 
     * [
     *      {
     *           "NumeroPedidoPortal": 0,
     *           "Itens": [
     *           {
     *               "Ean": "string",
     *               "Motivo": 0
     *           }
     *           ]
     *       }
     *   ]
     */
    public function cancelamento($body) {
        $token = $this->refreshToken();
        Log::channel('pfizer')->info('Cancelando pedido: ' . json_encode($body));
        $response = Http::withToken($token)->post($this->baseUrl . 'cancelamento', $body);
        $response->throw();
        if ($response->successful()) {
            $response = $response->json();
            if ($response['success']) {
                return $response;
            } else {
                Log::channel('pfizer')->info('Falha Cancelamento: ' . json_encode($response));
                return null;
            }
        } else {
            Log::channel('pfizer')->info('Falha Cancelamento: ' . json_encode($response));
            return null;
        } 
    }

    /**
     * Devolução de Notas Fiscais
     * $body: 
     * [
     *  {
     *      "NumeroPedidoPortal": 0,
     *      "NumeroNotaFiscal": "string",
     *      "SerieNotaFiscal": "string",
     *      "Itens": [
     *      {
     *          "EAN": "string",
     *          "Motivo": 0
     *      }
     *      ]
     *   }
     *  ]
     */
    public function devolucao($body) {
        $token = $this->refreshToken();
        Log::channel('pfizer')->info('Devolução NF: ' . json_encode($body));
        $response = Http::withToken($token)->post($this->baseUrl . 'devolucao', $body);
        $response->throw();
        if ($response->successful()) {
            $response = $response->json();
            if ($response['success']) {
                return $response;
            } else {
                Log::channel('pfizer')->info('Falha Devolução: ' . json_encode($response));
                return null;
            }
        } else {
            Log::channel('pfizer')->info('Falha Devolução: ' . json_encode($response));
            return null;
        } 
    }


    /**
     * Consulta retorno de pedido
     * Utilizado no pedido Direto
     */
    public function consultaRetorno($pedido) {
        Log::channel('pfizer')->info('Retornando pedidos');
        $token = $this->refreshToken();
        $response = Http::withToken($token)->get($this->baseUrl . 'consultaRetorno/' . $pedido);
        $response->throw();
        if ($response->successful()) {
            return $response->json();
        } else {
            Log::channel('pfizer')->error('Erro ao retornar pedido:' . json_encode($response));
            return null; 
        }
    }

    /**
     * Envio de estoques
     */
    public function estoques($body) {
        Log::channel('pfizer')->info('Enviando Estoques');
        Log::channel('pfizer')->info(json_encode([$body]));
        $token = $this->refreshToken();
        $response = Http::withToken($token)->post($this->baseUrl . 'estoque', [$body]);
        $response->throw();
        if ($response->successful()) {
            return $response->json();
        } else {
            Log::channel('pfizer')->error('Erro ao enviar estoques:' . json_encode($response));
            return null; 
        }
    }
}