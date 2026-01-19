<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddTarefaTiColumns extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('tarefas_ti', function (Blueprint $table) {
            $table->bigInteger('idsetor')->nullable();

            $table->foreign('idsetor')->references('id')->on('tabelas_genericas');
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
            $table->dropColumn('idsetor');
        });
    }
}
