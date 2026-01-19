<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateIaClientesInteracoesTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('ia_clientes_interacoes', function (Blueprint $table) {
            $table->bigIncrements('idinteracao');
            $table->bigInteger('idcliente');
            $table->string('descricao', 150);
            $table->string('acao', 1);           
            $table->string('status', 1);
            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();
            $table->foreign('idcliente')->references('idcliente')->on('ia_clientes');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('ia_clientes_interacoes');
    }
}
