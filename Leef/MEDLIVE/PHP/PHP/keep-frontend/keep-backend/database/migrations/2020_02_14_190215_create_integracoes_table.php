<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateIntegracoesTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('integracoes', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->string('origem', 30);
            $table->string('destino', 30);
            $table->string('alvo', 30);
            $table->datetime('ultima', 4)->nullable()->default('2019-01-01 ');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('integracoes');
    }
}
