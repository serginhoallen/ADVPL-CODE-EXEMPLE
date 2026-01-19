<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddLicitacaoProdutosCols extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('licitacao_produtos', function (Blueprint $table) {
            $table->bigInteger('recno_sz4')->nullable();
            $table->string('classe')->nullable();
            $table->bigInteger('recno_sz5')->nullable();
            $table->string('subclasse')->nullable();
            $table->string('unidade')->nullable();
            $table->string('unidade2')->nullable();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('licitacao_produtos', function (Blueprint $table) {
            $table->dropColumn('recno_sz4');
            $table->dropColumn('classe');
            $table->dropColumn('recno_sz5');
            $table->dropColumn('subclasse');
            $table->dropColumn('unidade');
            $table->dropColumn('unidade2');
        });
    }
}
