<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateIaDemandaPredicoes extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('ia_demanda_predicoes', function (Blueprint $table) {
            $table->bigIncrements('idpredicao');
            $table->bigInteger('recno_sb1');
            $table->bigInteger('idproduto')->nullable();
            $table->date('data');
            $table->bigInteger('regressao_15');
            $table->bigInteger('regressao_30');
            $table->bigInteger('regressao_45');
            $table->bigInteger('regressao_60');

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
        Schema::dropIfExists('ia_demanda_predicoes');
    }
}
