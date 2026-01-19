<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateDespesasTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('despesas', function (Blueprint $table) {
            $table->bigIncrements('iddespesa');
            $table->bigInteger('idusuario');
            $table->bigInteger('iduser_aprovador')->nullable();
            $table->string('descricao', 255)->nullable();
            $table->string('ccusto')->nullable();
            $table->string('natureza')->nullable();
            $table->string('fornecedor')->nullable();
            $table->string('nronota')->nullable();
            $table->timestamps(4);
            $table->datetime('vencimento', 4)->nullable();
            $table->float('valor')->nullable();
            $table->integer('status')->nullable();

            $table->datetime('deleted_at', 4)->nullable();

            $table->foreign('idusuario')->references('idusuario')->on('usuarios');
        });

        Schema::create('despesas_anexos', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->bigInteger('iddespesa');
            $table->string('descricao', 255)->nullable();
            $table->string('path', 255)->nullable();

            $table->datetime('deleted_at', 4)->nullable();

            $table->foreign('iddespesa')->references('iddespesa')->on('despesas');
        });

        Schema::create('despesas_aprovadores', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->bigInteger('idusuario');
            $table->bigInteger('iddespesa');
            $table->integer('status')->nullable();

            $table->datetime('deleted_at', 4)->nullable();

            $table->foreign('idusuario')->references('idusuario')->on('usuarios');
            $table->foreign('iddespesa')->references('iddespesa')->on('despesas');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('despesas');
        Schema::dropIfExists('despesas_anexos');
        Schema::dropIfExists('despesas_aprovadores');
    }
}
