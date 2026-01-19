<?php 

return [
    'cli' => env('SPARK_CLI', 'Medlive'),
    'url' => env('SPARK_URL', ''),
    'usuario' => env('SPARK_USER', ''),
    'senha' => env('SPARK_SENHA', ''),
    'options' => [
        "soap_version" => SOAP_1_1,
        "compression" => SOAP_COMPRESSION_ACCEPT | SOAP_COMPRESSION_GZIP | SOAP_COMPRESSION_DEFLATE,
        'cache_wsdl' => WSDL_CACHE_NONE,
        "connection_timeout" => 10000,
        "features" => SOAP_SINGLE_ELEMENT_ARRAYS,
        "exceptions" => false, 
        'encoding'   =>'UTF-8',
        'keep_alive' => false,
        "default_socket_timeout" => 5000,
        "login" => env('SPARK_USER', ''),
        "password" => env('SPARK_SENHA', '')
    ],
    'funcoes' => [
        'orderSt' => 'SparkOrderkBean?wsdl'
    ],
    'zpl_expedicao' => '^XA^SZ2^JMA^MCY^PMN^PW831~JSN^JZY^LH0,0^LRN^XZ^XA^DFE:SSFMT000.ZPL^FS^FT566,229^CI0^A0N,17,22^FDPedidoCliente:^FS^FT18,312^A0N,28,38^FD[CUNAM]^FS^FT17,350^A0N,28,38^FD[CUADDR]^FS^FT18,391^A0N,28,38^FD[CUCITY]^FS^FT22,418^A0N,17,23^FDTransportadora:^FS^FT20,445^A0N,28,38^FD[COURIER]^FS^FT562,260^A0N,34,46^FD[ORDERID]^FS^FT562,120^A0N,17,23^FDData:^FS^FT21,285^A0N,17,23^FDDestinatario:^FS^FT31,258^A0N,60,80^FD[ULLABEL]^FS^FT520,394^A0N,28,38^FDCEP:[CUZIP]^FS^FO20,108^GB537,159,3^FS^FO35,113^BY3^BCN,91,N,N^FD>:[ULLABEL]^FS^FT550,474^A0N,17,23^FDVolumes:^FS^FT549,510^A0N,39,53^FD[VOLTOT]^FS^FT23,474^A0N,17,23^FDSiglaDestino:^FS^FT171,474^A0N,17,23^FDRotaTransp:^FS^FT26,511^A0N,39,53^FD[SHIPMENT]^FS^FT169,511^A0N,39,53^FD[COUROUT]^FS^FO46,525^BCN,66,N,N^FD>;[TRACEBOXCODE]^FS^FO672,94^BY6^BXN,6,200,18,18,1,_^FD[TRACEBOXCODE]^FS^FO15,455^GB770,66,3^FS^FT21,104^A0N,17,23^FDUnitizador:^FS^FO161,457^GD0,62,3,B,L^FS^FO541,458^GD1,62,3,B,R^FS^FO15,400^GB770,58,3^FS^FO555,211^GB231,56,3^FS^FT562,142^A0N,17,23^FD[DATE]^FS^FT563,171^A0N,17,23^FDHora:^FS^FT562,192^A0N,17,23^FD[TIME]^FS^FO296,457^GD0,62,3,B,L^FS^FT302,474^A0N,17,23^FDNFe:^FS^FT301,511^A0N,39,53^FD[NF]^FS^XZ^XA^XFE:SSFMT000.ZPL^FS^PQ[COPIES],0,3,Y^XZ',
    'impressora_expedicao' => env('SPARK_IMPRESSORA_EXPEDICAO')
];