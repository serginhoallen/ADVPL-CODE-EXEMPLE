<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateIaRecorrenciasEmailsTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('ia_recorrencias_emails', function (Blueprint $table) {
            $table->bigIncrements('idemail');
            $table->bigInteger('idcliente');
            $table->bigInteger('idproduto');
            $table->datetime('envio', 4);
            
            $table->foreign('idcliente')->references('idcliente')->on('ia_clientes');
            $table->foreign('idproduto')->references('idproduto')->on('ia_produtos');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('ia_recorrencias_emails');
    }
}
