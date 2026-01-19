<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddIaRecorrenciasClientesColumns extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('ia_clientes', function (Blueprint $table) {
            $table->string('telefone', 60)->nullable();
            $table->string('contato')->nullable();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('ia_clientes', function (Blueprint $table) {
            $table->dropColumn('telefone');
            $table->dropColumn('contato');
        });
    }
}
