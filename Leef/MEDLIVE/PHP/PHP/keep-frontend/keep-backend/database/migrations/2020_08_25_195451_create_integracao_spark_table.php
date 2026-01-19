<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateIntegracaoSparkTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('integracao_spark', function (Blueprint $table) {
            $table->id();
            $table->string('pedido');
            $table->string('cliente');
            $table->string('loja');
            $table->string('item');
            $table->string('sequencia');
            $table->string('produto');
            $table->integer('quantidade');
            $table->string('lote')->nullable();
            $table->string('ordem');
            $table->integer('prioridade');
            $table->string('operacao');
            $table->longText('mensagem')->nullable();
            $table->datetime('datahora', 4);
            $table->datetime('ida_spark', 4)->nullable();
            $table->bigInteger('idusuario')->nullable();
            $table->bigInteger('recno_sc6')->nullable();
            $table->bigInteger('recno_sc5')->nullable();

            $table->foreign('idusuario')->references('idusuario')->on('usuarios');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('integracao_spark');
    }
}
