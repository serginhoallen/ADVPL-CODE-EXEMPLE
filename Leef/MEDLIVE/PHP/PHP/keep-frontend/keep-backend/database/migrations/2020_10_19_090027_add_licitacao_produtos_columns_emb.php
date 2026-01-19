<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddLicitacaoProdutosColumnsEmb extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('licitacao_produtos', function (Blueprint $table) {
            $table->integer('qtd_embalagem')->nullable();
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
            $table->dropColumn('qtd_embalagem');
        });
    }
}
