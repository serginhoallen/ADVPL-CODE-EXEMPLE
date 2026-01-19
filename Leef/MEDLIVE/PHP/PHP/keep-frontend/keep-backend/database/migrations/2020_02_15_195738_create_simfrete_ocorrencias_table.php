<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateSimfreteOcorrenciasTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('simfrete_ocorrencias', function (Blueprint $table) {
            $table->bigIncrements('idocorrencia');
            $table->string('idocorrenciaext')->unique();
            $table->string('codigo')->nullable();
            $table->string('tipo', 30)->nullable();
            $table->string('descricao')->nullable();
            $table->string('observacoes')->nullable();
            $table->datetime('datahora')->nullable();
            $table->bigInteger('idnota');

            $table->foreign('idnota')->references('idnota')->on('simfrete_notasfiscais');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('simfrete_ocorrencias');
    }
}
