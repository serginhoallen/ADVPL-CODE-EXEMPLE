<?php

use Illuminate\Support\Str;

return [

    /*
    |--------------------------------------------------------------------------
    | Default Database Connection Name
    |--------------------------------------------------------------------------
    |
    | Here you may specify which of the database connections below you wish
    | to use as your default connection for all database work. Of course
    | you may use many connections at once using the Database library.
    |
    */

    'default' => env('DB_CONNECTION', 'mysql'),

    /*
    |--------------------------------------------------------------------------
    | Database Connections
    |--------------------------------------------------------------------------
    |
    | Here are each of the database connections setup for your application.
    | Of course, examples of configuring each database platform that is
    | supported by Laravel is shown below to make development simple.
    |
    |
    | All database work in Laravel is done through the PHP PDO facilities
    | so make sure you have the driver for your particular database of
    | choice installed on your machine before you begin development.
    |
    */

    'connections' => [
        'intranet' => [
            'driver' => 'sqlsrv',
            'host' => env('DB_HOST', 'localhost'),
            'port' => env('DB_PORT', '1433'),
            'database' => env('DB_DATABASE', 'forge'),
            'username' => env('DB_USERNAME', 'forge'),
            'password' => env('DB_PASSWORD', ''),
            'charset' => 'utf8',
            'prefix' => '',
            'pooling'  => false,
            'options'  => [ ],
        ],
        'protheus' => [
            'driver' => 'sqlsrv',
            'host' => env('DB_HOST_PROTHEUS', 'localhost'),
            'port' => env('DB_PORT_PROTHEUS', '1433'),
            'database' => env('DB_DATABASE_PROTHEUS', 'forge'),
            'username' => env('DB_USERNAME_PROTHEUS', 'forge'),
            'password' => env('DB_PASSWORD_PROTHEUS', ''),
            'charset' => 'utf8',
            'prefix' => '',
            'pooling'  => false,
            'options'  => [],
        ],
        'totvs_25' => [
            'driver' => 'sqlsrv',
            'host' => env('DB_HOST_PROTHEUS', 'localhost'),
            'port' => env('DB_PORT_PROTHEUS', '1433'),
            'database' => 'TOTVS_25',
            'username' => env('DB_USERNAME_PROTHEUS', 'forge'),
            'password' => env('DB_PASSWORD_PROTHEUS', ''),
            'charset' => 'utf8',
            'prefix' => '',
            'pooling'  => false,
            'options'  => [],
        ],
        'totvsbi' => [
            'driver' => 'sqlsrv',
            'host' => env('DB_HOST_PROTHEUS', 'localhost'),
            'port' => env('DB_PORT_PROTHEUS', '1433'),
            'database' => 'TOTVSBI',
            'username' => env('DB_USERNAME_PROTHEUS', 'forge'),
            'password' => env('DB_PASSWORD_PROTHEUS', ''),
            'charset' => 'utf8',
            'prefix' => '',
            'pooling'  => false,
            'options'  => [],
        ],
        'cobranca' => [
            'driver' => 'sqlsrv',
            'host' => env('DB_HOST_COBRANCA', 'localhost'),
            'port' => env('DB_PORT_COBRANCA', '1433'),
            'database' => env('DB_DATABASE_COBRANCA', 'forge'),
            'username' => env('DB_USERNAME_COBRANCA', 'forge'),
            'password' => env('DB_PASSWORD_COBRANCA', ''),
            'charset' => 'utf8',
            'prefix' => '',
            'pooling'  => false,
            'options'  => [],
        ],

        'spark' => [
            'driver' => 'pgsql',
            'url' => env('DATABASE_URL'),
            'host' => env('DB_HOST_SPARK', '127.0.0.1'),
            'port' => env('DB_PORT_SPARK', '5432'),
            'database' => env('DB_DATABASE_SPARK', 'forge'),
            'username' => env('DB_USERNAME_SPARK', 'forge'),
            'password' => env('DB_PASSWORD_SPARK', ''),
            'charset' => 'utf8',
            'prefix' => '',
            'prefix_indexes' => true,
            'schema' => 'public',
            'sslmode' => 'prefer',
        ],
    ],

    /*
    |--------------------------------------------------------------------------
    | Migration Repository Table
    |--------------------------------------------------------------------------
    |
    | This table keeps track of all the migrations that have already run for
    | your application. Using this information, we can determine which of
    | the migrations on disk haven't actually been run in the database.
    |
    */

    'migrations' => 'migrations',

    /*
    |--------------------------------------------------------------------------
    | Redis Databases
    |--------------------------------------------------------------------------
    |
    | Redis is an open source, fast, and advanced key-value store that also
    | provides a richer body of commands than a typical key-value system
    | such as APC or Memcached. Laravel makes it easy to dig right in.
    |
    */

    'redis' => [

        'client' => env('REDIS_CLIENT', 'phpredis'),

        'options' => [
            'cluster' => env('REDIS_CLUSTER', 'redis'),
            'prefix' => env('REDIS_PREFIX', Str::slug(env('APP_NAME', 'laravel'), '_').'_database_'),
        ],

        'default' => [
            'url' => env('REDIS_URL'),
            'host' => env('REDIS_HOST', '127.0.0.1'),
            'password' => env('REDIS_PASSWORD', null),
            'port' => env('REDIS_PORT', 6379),
            'database' => env('REDIS_DB', 0),
        ],

        'cache' => [
            'url' => env('REDIS_URL'),
            'host' => env('REDIS_HOST', '127.0.0.1'),
            'password' => env('REDIS_PASSWORD', null),
            'port' => env('REDIS_PORT', 6379),
            'database' => env('REDIS_CACHE_DB', 1),
        ],

    ],

];
