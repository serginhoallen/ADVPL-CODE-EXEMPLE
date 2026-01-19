<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateArduinoSensoresMedicoesTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('arduino_sensores_medicoes', function (Blueprint $table) {
            $table->increments('idmedicao');
            $table->integer('idsensor');
            $table->decimal('temperatura', 6, 2);
            $table->decimal('umidade', 6, 2);
            $table->datetime('datahora', 4);
            $table->bigInteger('timestamp')->nullable();

            $table->foreign('idsensor')->references('idsensor')->on('arduino_sensores');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('arduino_sensores_medicoes');
    }
}
