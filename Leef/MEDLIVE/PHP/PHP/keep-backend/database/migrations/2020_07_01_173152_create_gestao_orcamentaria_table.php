<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateGestaoOrcamentariaTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('gestao_orcamentaria', function (Blueprint $table) {
            $table->bigIncrements('idorcamento');
            $table->bigInteger('idcontacontabil');           
            $table->string('ccusto');
            $table->integer('ano');
            $table->decimal('orc_jan', 14, 2)->nullable();
            $table->decimal('cus_jan', 14, 2)->nullable();
            $table->decimal('orc_fev', 14, 2)->nullable();
            $table->decimal('cus_fev', 14, 2)->nullable();
            $table->decimal('orc_mar', 14, 2)->nullable();
            $table->decimal('cus_mar', 14, 2)->nullable();
            $table->decimal('orc_abr', 14, 2)->nullable();
            $table->decimal('cus_abr', 14, 2)->nullable();
            $table->decimal('orc_mai', 14, 2)->nullable();
            $table->decimal('cus_mai', 14, 2)->nullable();
            $table->decimal('orc_jun', 14, 2)->nullable();
            $table->decimal('cus_jun', 14, 2)->nullable();
            $table->decimal('orc_jul', 14, 2)->nullable();
            $table->decimal('cus_jul', 14, 2)->nullable();
            $table->decimal('orc_ago', 14, 2)->nullable();
            $table->decimal('cus_ago', 14, 2)->nullable();
            $table->decimal('orc_set', 14, 2)->nullable();
            $table->decimal('cus_set', 14, 2)->nullable();
            $table->decimal('orc_out', 14, 2)->nullable();
            $table->decimal('cus_out', 14, 2)->nullable();
            $table->decimal('orc_nov', 14, 2)->nullable();
            $table->decimal('cus_nov', 14, 2)->nullable();
            $table->decimal('orc_dez', 14, 2)->nullable();
            $table->decimal('cus_dez', 14, 2)->nullable();
            $table->boolean('finalizada')->nullable();
            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('gestao_orcamentaria');
    }
}
