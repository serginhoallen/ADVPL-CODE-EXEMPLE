<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateFichaClientesInteracoesTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('ficha_clientes_interacoes', function (Blueprint $table) {
            $table->id();
            $table->text('interacao');
            $table->string('liberacao');
            $table->string('aprovado');
            $table->bigInteger('idusuario');
            $table->bigInteger('idficha');
            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();

            $table->foreign('idusuario')->references('idusuario')->on('usuarios');
            $table->foreign('idficha')->references('idficha')->on('ficha_clientes');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('ficha_clientes_interacoes');
    }
}
