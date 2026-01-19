<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateIaRecorrenciasFabricantesTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('ia_fabricantes', function (Blueprint $table) {
            $table->bigIncrements('idfabricante');
            $table->string('codigo', 10);
            $table->string('loja', 4);
            $table->string('nome');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('ia_recorrencias_fabricantes');
    }
}
