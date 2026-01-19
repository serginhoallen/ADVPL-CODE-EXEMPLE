<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddIaSituacaoClientesColumns extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('ia_situacao_clientes_mes', function (Blueprint $table) {
            $table->string('reativado', 1)->nullable();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('ia_situacao_clientes_mes', function (Blueprint $table) {
            $table->dropColumn('reativado');
        });
    }
}
