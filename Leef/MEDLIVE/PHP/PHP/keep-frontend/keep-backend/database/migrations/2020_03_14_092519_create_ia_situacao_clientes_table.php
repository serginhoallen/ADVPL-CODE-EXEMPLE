<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateIaSituacaoClientesTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('ia_situacao_clientes', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->bigInteger('idcliente');
            $table->date('data');
            $table->integer('dias_sem_compra');
            $table->string('situacao', 30);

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
        Schema::dropIfExists('ia_situacao_clientes');
    }
}
