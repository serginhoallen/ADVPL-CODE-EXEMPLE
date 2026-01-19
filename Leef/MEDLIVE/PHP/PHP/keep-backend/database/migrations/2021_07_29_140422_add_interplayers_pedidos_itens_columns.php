<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddInterplayersPedidosItensColumns extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('interplayers_pedidos_itens', function (Blueprint $table) {
            $table->bigInteger('recno_sc7')->nullable();
            $table->integer('quantidade_solicitada')->nullable();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('interplayers_pedidos_itens', function (Blueprint $table) {
            $table->dropColumn(['recno_sc7','quantidade_solicitada']);
        });
    }
}
