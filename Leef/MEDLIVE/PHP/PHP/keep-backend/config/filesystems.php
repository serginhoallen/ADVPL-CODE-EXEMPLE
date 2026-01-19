<?php

return [

    /*
    |--------------------------------------------------------------------------
    | Default Filesystem Disk
    |--------------------------------------------------------------------------
    |
    | Here you may specify the default filesystem disk that should be used
    | by the framework. The "local" disk, as well as a variety of cloud
    | based disks are available to your application. Just store away!
    |
    */

    'default' => env('FILESYSTEM_DRIVER', 'local'),

    /*
    |--------------------------------------------------------------------------
    | Default Cloud Filesystem Disk
    |--------------------------------------------------------------------------
    |
    | Many applications store files both locally and in the cloud. For this
    | reason, you may specify a default "cloud" driver here. This driver
    | will be bound as the Cloud disk implementation in the container.
    |
    */

    'cloud' => env('FILESYSTEM_CLOUD', 's3'),

    /*
    |--------------------------------------------------------------------------
    | Filesystem Disks
    |--------------------------------------------------------------------------
    |
    | Here you may configure as many filesystem "disks" as you wish, and you
    | may even configure multiple disks of the same driver. Defaults have
    | been setup for each driver as an example of the required options.
    |
    | Supported Drivers: "local", "ftp", "sftp", "s3"
    |
    */

    'disks' => [

        'local' => [
            'driver' => 'local',
            'root' => storage_path('app'),
        ],

        'public' => [
            'driver' => 'local',
            'root' => storage_path('app/public'),
            'url' => env('APP_URL').'/storage',
            'visibility' => 'public',
        ],

        'arq_tarefas' => [
            'driver' => 'local',
            'root' => storage_path('app/public/arq_tarefas'),
            'url' => env('APP_URL').'/storage/arq_tarefas',
            'visibility' => 'public',
        ],

        'exports' => [
            'driver' => 'local',
            'root' => storage_path('app/exports'),
        ],

        'notas_saida' => [
            'driver' => 'local',
            'root' => storage_path('app/notas_saida'),
        ],

        'notas_entrada' => [
            'driver' => 'local',
            'root' => storage_path('app/notas_entrada'),
        ],

        'contratos' => [
            'driver' => 'local',
            'root' => '/mnt/contratos',
        ],

        'ficha_cliente_doc' => [
            'driver' => 'local',
            'root' => '/mnt/ficha_cliente_doc',
        ],

        'despesas_doc' => [
            'driver' => 'local',
            'root' => storage_path('app/public/despesas_doc'),
            'url' => env('APP_URL').'/storage/despesas_doc',
            'visibility' => 'public',
        ],

        'cliente_doc' => [
            'driver' => 'local',
            'root' => '/mnt/cliente_doc',
        ],

        'saomiguel' => [
            'driver' => 'local',
            'root' => '/mnt/saomiguel',
        ],

        'anexos_sac' => [
            'driver' => 'local',
            'root' => '/mnt/anexos_sac',
        ],

        'ftp_pharmalink' => [
            'driver' => 'ftp',
            'host' => "179.188.54.2",
            // 'host' => 'linux1.ftpmultiusuario.ws',
            'username' => "ftpapi@medlive",
            'password' => "FAPI37852645#ti",
            //'ssl'      => false,
            'timeout'  => 120,
            'passive' => true
        ],

    ],

];
