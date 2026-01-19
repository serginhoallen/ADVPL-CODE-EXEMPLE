<?php 

    return [
        //De-para Status dos prospects (Protheus -> Keep)
        'status_prospects' => [
            '0' => 'Não Contatado',
            '1' => 'Qualificado',
            '2' => 'Interesse',
            '5' => 'Cancelado/Sem Interesse',
            '6' => 'Fechamento'
        ],
        //Configurações WEBSERVICE
        'webservice' => [
            'wsdl' => [
                'lib_ped' => 'http://192.168.1.247:8079/ws/UNIWS_COBRANCA.apw?WSDL',
                'lib_ped_regra' => 'http://192.168.1.247:8079/ws/UNIWS_COBRANCA.apw?WSDL',
                'inclusao_cliente' => 'http://192.168.1.247:8079/ws/WSCLIENTES.apw?WSDL',
                'inclusao_cliente_ficha' => 'http://192.168.1.247:8079/ws/WSCLIENTES.apw?WSDL',
                'notas' => 'http://192.168.1.247:8079/ws/WSNOTAS.apw?WSDL',
                'mov_estoque' => 'http://192.168.1.247:8079/ws/WSESTOQUES.apw?WSDL',
                'blq_estoque' => 'http://192.168.1.247:8079/ws/WSESTOQUES.apw?WSDL',
                'lib_estoque' => 'http://192.168.1.247:8079/ws/WSESTOQUES.apw?WSDL',
                'enderecar' => 'http://192.168.1.247:8079/ws/WSESTOQUES.apw?WSDL'
            ],
            'options' => [
                "soap_version" => SOAP_1_1,
                "compression" => SOAP_COMPRESSION_ACCEPT | SOAP_COMPRESSION_GZIP | SOAP_COMPRESSION_DEFLATE,
                'cache_wsdl' => WSDL_CACHE_NONE,
                "trace" => 1,
                "connection_timeout" => 10000,
                "features" => SOAP_SINGLE_ELEMENT_ARRAYS,
                "exceptions" => false, 
                'encoding'   =>'UTF-8',
                'keep_alive' => false,
                "default_socket_timeout" => 5000,
            ],
            'rest' => [
                'fat_pedido' => env('REST_PROTHEUS_URL').'/wsnfs',
                'mov_multipla' => env('REST_PROTHEUS_URL').'/estoques/movmultipla',
                'enderecar' => env('REST_PROTHEUS_URL').'/estoques/enderecar',
                'impressaodanfe' => env('REST_PROTHEUS_URL').'/downloadnfe',
                'inclusao_cliente' => env('REST_PROTHEUS_URL').'/clientes/cadastrar',
                'inclusao_cotacao' => env('REST_PROTHEUS_URL').'/cotacoes/cadastrar',
                'transmitir' => env('REST_PROTHEUS_URL').'/faturamento/transmitir'
            ] 
        ],
        //status nota fiscal
        'status_nota' => [
            '1' => 'NFe Recebida',
            '2' => 'NFe Assinada',
            '3' => 'NFe com falha no schema XML',
            '4' => 'NFe transmitida',
            '5' => 'NFe com problemas',
            '6' => 'NFe autorizada',
            '7' => 'Cancelamento'
        ]
    ];