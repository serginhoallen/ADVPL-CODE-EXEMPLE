<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddIaProdutosFabricanteColumn extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('ia_produtos', function (Blueprint $table) {
            $table->bigInteger('idfabricante')->nullable();
            $table->string('unidade')->nullable();
            $table->string('filial')->nullable();

            $table->foreign('idfabricante')->references('idfabricante')->on('ia_fabricantes');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('ia_produtos', function (Blueprint $table) {
            $table->dropColumn('unidade');
            $table->dropColumn('filial');
            $table->dropColumn('idfabricante');
        });
    }
}
