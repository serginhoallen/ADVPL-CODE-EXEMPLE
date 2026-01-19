<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddSacChamadosColunas extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('sac_chamados', function (Blueprint $table) {
            $table->bigInteger('recno_sa2')->nullable();
            $table->bigInteger('recno_sa4')->nullable();
            $table->string('notasfiscais', 200)->nullable();
            $table->datetime('data_reabertura', 4)->nullable();
            $table->integer('origem_problema')->nullable();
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
            $table->dropColumn('recno_sa2');
            $table->dropColumn('recno_sa4');
            $table->dropColumn('notasfiscais');
            $table->dropColumn('data_reabertura');
            $table->dropColumn('origem_problema');
        });
    }
}
