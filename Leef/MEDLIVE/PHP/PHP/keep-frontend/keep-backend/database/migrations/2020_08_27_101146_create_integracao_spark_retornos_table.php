<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateIntegracaoSparkRetornosTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('integracao_spark_retornos', function (Blueprint $table) {
            $table->id();
            $table->string('filial', 4);
            $table->string('pedido', 6);
            $table->string('produto', 15);
            $table->string('item', 2);
            $table->string('lote', 40);
            $table->integer('qtd_coletada');
            $table->string('ordem', 50);
            $table->string('notafiscal', 9)->nullable();
            $table->string('serie', 3)->nullable();
            $table->string('chavenf', 44)->nullable(); 
            $table->datetime('req_protheus', 4)->nullable();
            $table->datetime('ret_protheus', 4)->nullable();
            $table->datetime('upd_spark', 4)->nullable();
            $table->string('mensagem', 500)->nullable();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('integracao_spark_retornos');
    }
}
