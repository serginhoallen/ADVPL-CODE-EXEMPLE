<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AdjustSacChamadosTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('sac_chamados', function (Blueprint $table) {
            $table->bigInteger('descricao')->change();
            $table->bigInteger('motivo')->change();
            $table->bigInteger('solucao')->change();
            $table->bigInteger('origem')->change();
        });

       
        Schema::table('sac_chamados', function (Blueprint $table) {
            $table->renameColumn('descricao', 'idocorrido');
            $table->renameColumn('motivo', 'idmotivo');
            $table->renameColumn('origem', 'idorigem');
            $table->renameColumn('solucao', 'idsolucao');

            $table->foreign('idocorrido')->references('id')->on('tabelas_genericas');
            $table->foreign('idmotivo')->references('id')->on('tabelas_genericas');
            $table->foreign('idorigem')->references('id')->on('tabelas_genericas');
            $table->foreign('idsolucao')->references('id')->on('tabelas_genericas');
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
            //
        });
    }
}
