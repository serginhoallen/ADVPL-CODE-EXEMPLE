<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateIaCotacoesTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('ia_cotacao', function (Blueprint $table) {
            $table->bigIncrements('idcotacao');
            $table->bigInteger('idinteracao');
            $table->bigInteger('idproduto');
            $table->bigInteger('idcliente');
            $table->bigInteger('idfornecedor');
            $table->bigInteger('quantidade');
            $table->string('observacao', 150);           
            $table->string('cotacao_ganha', 1);
            $table->string('cotacao', 150);           
            $table->string('duracao', 150);           
            $table->bigInteger('preco_total', 14, 2);           
            $table->decimal('preco_ganho', 14, 2);         
            $table->string('marca_concorrencia', 150);
            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();

            $table->foreign('idinteracao')->references('idinteracao')->on('ia_clientes_interacoes');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('ia_cotacoes');
    }
}
