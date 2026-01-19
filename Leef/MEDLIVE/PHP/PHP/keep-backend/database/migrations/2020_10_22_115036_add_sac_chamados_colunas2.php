<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddSacChamadosColunas2 extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('sac_chamados', function (Blueprint $table) {
            $table->string('nf_devolucao', 500)->nullable();
            $table->decimal('vlr_origem', 18, 2)->nullable();
            $table->datetime('data_encerramento', 4)->nullable();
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
            $table->dropColumn('nf_devolucao');
            $table->dropColumn('vlr_origem');
            $table->dropColumn('data_encerramento');
        });
    }
}
