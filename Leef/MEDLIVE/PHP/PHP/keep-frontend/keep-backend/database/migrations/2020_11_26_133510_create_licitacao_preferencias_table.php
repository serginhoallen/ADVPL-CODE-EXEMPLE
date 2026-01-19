<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateLicitacaoPreferenciasTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('licitacao_preferencias', function (Blueprint $table) {
            $table->id();
            $table->bigInteger('idproduto');
            $table->integer('ac')->nullable();
            $table->integer('al')->nullable();
            $table->integer('ap')->nullable();
            $table->integer('am')->nullable();
            $table->integer('ba')->nullable();
            $table->integer('ce')->nullable();
            $table->integer('df')->nullable();
            $table->integer('es')->nullable();
            $table->integer('go')->nullable();
            $table->integer('ma')->nullable();
            $table->integer('mt')->nullable();
            $table->integer('ms')->nullable();
            $table->integer('mg')->nullable();
            $table->integer('pa')->nullable();
            $table->integer('pb')->nullable();
            $table->integer('pr')->nullable();
            $table->integer('pe')->nullable();
            $table->integer('pi')->nullable();
            $table->integer('rj')->nullable();
            $table->integer('rn')->nullable();
            $table->integer('rs')->nullable();
            $table->integer('ro')->nullable();
            $table->integer('rr')->nullable();
            $table->integer('sc')->nullable();
            $table->integer('sp')->nullable();
            $table->integer('se')->nullable();
            $table->integer('to')->nullable();
            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();

            $table->foreign('idproduto')->references('id')->on('licitacao_produtos');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('licitacao_preferencias');
    }
}
