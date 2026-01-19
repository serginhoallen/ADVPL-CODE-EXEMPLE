<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateBiDivergenciaLoteTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('bi_divergencia_lote', function (Blueprint $table) {
            $table->id();
            $table->string('ordem');
            $table->string('cod_produto');
            $table->string('desc_produto')->nullable();
            $table->string('lote');
            $table->timestamps(4);

            $table->index(['cod_produto','lote']);
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('bi_divergencia_lote');
    }
}
