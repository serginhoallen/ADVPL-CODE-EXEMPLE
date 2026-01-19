<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateLojaintegradaIntegracoesTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('lojaintegrada_integracoes', function (Blueprint $table) {
            $table->id();
            $table->bigInteger('idproduto');
            $table->datetime('datahora', 4);
            $table->string('descricao', 50);
            $table->text('body');
            $table->boolean('sucesso');
            $table->text('mensagem')->nullable();

            $table->foreign('idproduto')->references('id')->on('lojaintegrada_produtos');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('lojaintegrada_integracoes');
    }
}
