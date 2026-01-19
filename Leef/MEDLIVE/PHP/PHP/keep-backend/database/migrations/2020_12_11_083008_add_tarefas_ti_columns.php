<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddTarefasTiColumns extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('tarefas_ti', function (Blueprint $table) {
            $table->integer('grau_prioridade')->nullable();
            $table->integer('sequencia')->nullable();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('tarefas_ti', function (Blueprint $table) {
            $table->dropColumn('grau_prioridade');
            $table->dropColumn('sequencia');
        });
    }
}
