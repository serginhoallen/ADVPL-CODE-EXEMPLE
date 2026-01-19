<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddPhrmalinkPedidositensColumns extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('pharmalink_pedido_itens', function (Blueprint $table) {
            $table->integer('qtdAtendida')->nullable();
            $table->string('motivo', 30)->nullable();
            $table->boolean('cancelado')->nullable();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('pharmalink_pedido_itens', function (Blueprint $table) {
            $table->dropColumn('qtdAtendida');
            $table->dropColumn('motivo');
            $table->dropColumn('cancelado');
        });
    }
}
