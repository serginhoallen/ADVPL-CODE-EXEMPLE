<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateIaSituacaoClientesMesTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('ia_situacao_clientes_mes', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->integer('ano');
            $table->integer('mes');
            $table->bigInteger('idcliente');
            $table->date('data');
            $table->integer('dias_sem_compra');
            $table->string('situacao', 30);

            $table->foreign('idcliente')->references('idcliente')->on('ia_clientes');

            $table->unique(['idcliente', 'ano', 'mes']);
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('ia_situacao_clientes_mes');
    }
}
