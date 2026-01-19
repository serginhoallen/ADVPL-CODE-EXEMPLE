<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateAtivosTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('ti_ativos', function (Blueprint $table) {
            $table->bigIncrements('idativo');           
            $table->string('patrimonio', 10);
            $table->string('tipo', 20);
            $table->string('marca', 20);
            $table->string('modelo', 50);
            $table->string('windows', 50);
            $table->string('oem', 3);
            $table->string('ram', 8);
            $table->string('processador', 30);
            $table->string('placa_adicional', 30);
            $table->string('hd', 8);
            $table->string('ssd', 8);
            $table->string('office', 50);
            $table->string('usuario', 40);
            $table->string('colaborador', 100);
            $table->datetime('aquisicao', 4)->nullable();
            $table->string('localizacao', 60);
            $table->string('situacao', 20);
            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('ti_ativos');
    }
}
