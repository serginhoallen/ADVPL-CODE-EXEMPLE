<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddIaSituacaoClienteMesCol extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('ia_situacao_clientes_mes', function (Blueprint $table) {
            $table->boolean('bloqueado')->nullable();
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
            $table->dropColumn('bloqueado');
        });
    }
}
