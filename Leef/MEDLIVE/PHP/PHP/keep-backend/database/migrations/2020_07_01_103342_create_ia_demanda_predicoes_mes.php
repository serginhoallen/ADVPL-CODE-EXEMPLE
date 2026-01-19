<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateIaDemandaPredicoesMes extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('ia_demanda_predicoes_mes', function (Blueprint $table) {
            $table->bigIncrements('idpredicao_mes');
            $table->integer('ano');
            $table->integer('mes');
            $table->bigInteger('recno_sb1');
            $table->bigInteger('idproduto')->nullable();
            $table->bigInteger('regressao_1');
            $table->bigInteger('regressao_2');
            $table->bigInteger('regressao_3');
            $table->bigInteger('regressao_4');
            $table->bigInteger('regressao_5');
            $table->bigInteger('regressao_6');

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
        Schema::dropIfExists('ia_demanda_predicoes_mes');
    }
}
