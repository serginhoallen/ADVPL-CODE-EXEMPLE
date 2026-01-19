<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateIaRecorrenciasInteracoesTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('ia_recorrencias_interacoes', function (Blueprint $table) {
            $table->bigIncrements('idinteracao');
            $table->string('texto', 1000);
            $table->bigInteger('idcliente');
            $table->bigInteger('idproduto');
            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();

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
        Schema::dropIfExists('ia_recorrencias_interacoes');
    }
}
