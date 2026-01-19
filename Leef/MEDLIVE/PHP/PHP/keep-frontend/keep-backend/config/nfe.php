<?php 

return [
    'configJson' => json_encode([
        'tpAmb' => 1,
        'siglaUF' => 'RS',
        'cnpj' => '07752236000123',
        'razaosocial' => "Medilar Importacao e Distribuicao de Produtos Medico Hospitalares S/A",
        'versao' => '4.00',
        'schemes' => base_path('vendor/nfephp-org/sped-nfe/schemes/PL_009_V4')//storage_path('app/certificados/schemas')
    ])
];