<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateSimfreteFaturasTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('simfrete_faturas', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->string('faturaNumero', 100);
            $table->date('emissao')->nullable();
            $table->date('vencimento')->nullable();
            $table->date('vencimentoOriginal')->nullable();
            $table->bigInteger('idtransportadora')->nullable();
            $table->string('transportadoraCnpj', 14)->nullable();
            $table->string('transportadoraNome', 100)->nullable();
            $table->decimal('valorCobrado', 14, 2)->nullable();
            $table->decimal('valorAprovado', 14, 2)->nullable();
            $table->decimal('valorAprovadoFatura', 14, 2)->nullable();
            $table->decimal('valorCalculado', 14, 2)->nullable();
            $table->string('faturaSituacao', 50)->nullable();
            $table->string('tipoPagamento', 50)->nullable();
            $table->string('aprovacaoUsuario', 50)->nullable();
            $table->dateTime('aprovacaoDataHora')->nullable();

            $table->foreign('idtransportadora')->references('idpessoa')->on('simfrete_pessoas');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('simfrete_faturas');
    }
}
