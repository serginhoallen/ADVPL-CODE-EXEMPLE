<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateChamadasTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('chamadas', function (Blueprint $table) {
            $table->bigIncrements('idchamada');
            $table->bigInteger('idusuario');
            $table->datetime('dataini', 4)->nullable();
            $table->integer('duracao')->nullable();
            $table->string('arquivo', 1000)->nullable();
            $table->string('origem', 100);
            $table->string('destino', 100);
            $table->string('idnative', 50)->nullable();
            $table->string('situacao', 50)->nullable();
            $table->string('mensagem', 500)->nullable();
            $table->string('direcao', 50)->nullable();
            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();

            $table->foreign('idusuario')->references('idusuario')->on('usuarios');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('chamadas');
    }
}
