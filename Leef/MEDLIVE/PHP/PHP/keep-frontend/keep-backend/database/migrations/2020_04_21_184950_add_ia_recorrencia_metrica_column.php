<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddIaRecorrenciaMetricaColumn extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('ia_recorrencias_metricas', function (Blueprint $table) {
            $table->string('origem', 30)->nullable();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('ia_recorrencias_metricas', function (Blueprint $table) {
            $table->dropColumn('origem');
        });
    }
}
