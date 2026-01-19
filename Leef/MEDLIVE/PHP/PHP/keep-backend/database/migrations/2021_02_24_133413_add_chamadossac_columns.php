<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddChamadossacColumns extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('sac_chamados', function (Blueprint $table) {
            $table->bigInteger('idtipo')->nullable();
            $table->bigInteger('idprioridade')->nullable();

            $table->foreign('idtipo')->references('id')->on('tabelas_genericas');
            $table->foreign('idprioridade')->references('id')->on('tabelas_genericas');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('sac_chamados', function (Blueprint $table) {
            $table->dropForeign('sac_chamados_idtipo_foreign');
            $table->dropForeign('sac_chamados_idprioridade_foreign');
            $table->dropColumn('idtipo');
            $table->dropColumn('idprioridade');
        });
    }
}
