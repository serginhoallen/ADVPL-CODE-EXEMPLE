<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateDemandaHistoricosTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('ia_demanda_historicos', function (Blueprint $table) {
            $table->bigIncrements('iddemanda_hist');
            $table->integer('mes');
            $table->integer('ano');
            $table->string('armazem');
            $table->bigInteger('idproduto');
            $table->decimal('quantidade_venda', 14, 2);
            $table->decimal('valor_venda', 14, 2);
            $table->string('nfs_venda', 2000);
            $table->decimal('quantidade_compra', 14, 2);
            $table->decimal('valor_compra', 14, 2);
            $table->string('nfs_compra', 2000);
            $table->decimal('quantidade_devolucao', 14, 2);
            $table->decimal('valor_devolucao', 14, 2);
            $table->string('nfs_devolucao', 2000);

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
        Schema::dropIfExists('ia_demanda_historicos');
    }
}
