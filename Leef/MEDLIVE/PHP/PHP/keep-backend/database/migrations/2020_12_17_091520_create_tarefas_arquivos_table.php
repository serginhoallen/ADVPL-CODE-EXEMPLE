<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateTarefasArquivosTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('tarefas_arquivos', function (Blueprint $table) {
            $table->id();
            $table->string('name');
            $table->string('url');
            $table->bigInteger('idtarefa');
            $table->bigInteger('idinteracao')->nullable();
            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();

            $table->foreign('idtarefa')->references('idtarefa')->on('tarefas');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('tarefas_arquivos');
    }
}
