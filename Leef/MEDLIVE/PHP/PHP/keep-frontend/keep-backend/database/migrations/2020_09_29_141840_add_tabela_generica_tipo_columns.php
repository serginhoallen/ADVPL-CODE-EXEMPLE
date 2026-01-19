<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddTabelaGenericaTipoColumns extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('tabelas_genericas', function (Blueprint $table) {
            $table->boolean('cabecalho')->default(false);
            $table->string('descricao', 200)->nullable();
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
            $table->dropColumn('cabecalho');
            $table->dropColumn('descricao');
        });
    }
}
