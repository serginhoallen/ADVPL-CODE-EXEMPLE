<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddTabelaGenericaColumn extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('tabelas_genericas', function (Blueprint $table) {
            $table->bigInteger('idrelacionado')->nullable();

            $table->foreign('idrelacionado')->references('id')->on('tabelas_genericas');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('tabelas_genericas', function (Blueprint $table) {
            $table->dropColumn('idrelacionado');
        });
    }
}
