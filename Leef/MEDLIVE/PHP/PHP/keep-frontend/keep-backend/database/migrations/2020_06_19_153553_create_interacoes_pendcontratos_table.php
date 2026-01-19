<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateInteracoesPendcontratosTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('interacoes_pendcontratos', function (Blueprint $table) {
            $table->bigIncrements('idinteracao');
            $table->integer('recno_produto')->nullable();
            $table->integer('recno_pedido')->nullable();
            $table->integer('recno_contrato')->nullable();
            $table->integer('recno_cliente')->nullable();
            $table->text('interacao');
            $table->bigInteger('idusuario');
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
        Schema::dropIfExists('interacoes_pendcontratos');
    }
}
