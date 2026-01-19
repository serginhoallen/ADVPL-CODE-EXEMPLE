<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateTarefasTiTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('tarefas_ti', function (Blueprint $table) {
            $table->id();
            $table->bigInteger('idtarefa');
            $table->date('prazo')->nullable();
            $table->decimal('esforco', 10, 1)->nullable();
            $table->text('assunto')->nullable();
            $table->bigInteger('idresponsavel')->nullable();
            $table->bigInteger('idequipe')->nullable();
            $table->bigInteger('idcategoria')->nullable();
            $table->bigInteger('idsubcategoria')->nullable();
            $table->bigInteger('idprioridade')->nullable();
            $table->bigInteger('idorigem')->nullable();
            $table->bigInteger('idstatus')->nullable();
            $table->bigInteger('idnatureza')->nullable();
            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();

            $table->foreign('idtarefa')->references('idtarefa')->on('tarefas');
            $table->foreign('idresponsavel')->references('idusuario')->on('usuarios');
            $table->foreign('idequipe')->references('id')->on('tabelas_genericas');
            $table->foreign('idcategoria')->references('id')->on('tabelas_genericas');
            $table->foreign('idsubcategoria')->references('id')->on('tabelas_genericas');
            $table->foreign('idprioridade')->references('id')->on('tabelas_genericas');
            $table->foreign('idorigem')->references('id')->on('tabelas_genericas');
            $table->foreign('idstatus')->references('id')->on('tabelas_genericas');
            $table->foreign('idnatureza')->references('id')->on('tabelas_genericas');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('tarefas_ti');
    }
}
