<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateContratoArquivosTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('contrato_arquivos', function (Blueprint $table) {
            $table->bigIncrements('idarquivo');
            $table->bigInteger('idusuario');
            $table->bigInteger('recno_cn9');
            $table->string('nome', 100);
            $table->string('path', 1500);
            $table->string('tags', 300)->nullable();
            $table->date('validade')->nullable();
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
        Schema::dropIfExists('contrato_arquivos');
    }
}
