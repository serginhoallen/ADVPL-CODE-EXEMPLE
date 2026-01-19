<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddTarefaInteracaoColumns extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('tarefas_interacoes', function (Blueprint $table) {
            $table->bigInteger('idusuario')->nullable();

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
        Schema::table('tarefas_interacoes', function (Blueprint $table) {
            $table->dropColumn('idusuario');
        });
    }
}
