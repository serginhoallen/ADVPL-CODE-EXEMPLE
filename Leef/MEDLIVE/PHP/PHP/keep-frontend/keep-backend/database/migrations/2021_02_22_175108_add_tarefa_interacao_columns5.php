<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddTarefaInteracaoColumns5 extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('tarefas_interacoes', function (Blueprint $table) {
            $table->float('esforco')->nullable();
            $table->index('idtarefa');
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
            $table->dropColumn('esforco');
        });
    }
}
