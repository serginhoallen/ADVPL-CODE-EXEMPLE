<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateTabelasGenericasTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('tabelas_genericas', function (Blueprint $table) {
            $table->id();
            $table->string('tabela');
            $table->string('chave');
            $table->string('valor')->nullable();
            $table->datetime('deleted_at', 4)->nullable();
            $table->timestamps(4);

            $table->index(['tabela','deleted_at'], 'idx_01');
            $table->index(['tabela','chave','deleted_at'], 'idx_02');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('tabelas_genericas');
    }
}
