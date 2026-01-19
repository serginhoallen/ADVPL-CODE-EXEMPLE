<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddTarefasTiColumns2 extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('tarefas_ti', function (Blueprint $table) {
            $table->datetime('aprovacao', 4)->nullable();
            $table->integer('avaliacao')->nullable();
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
            $table->dropColumn(['aprovacao','avaliacao']);
        });
    }
}
