<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddInterplayersPedidosColumns extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('interplayers_pedidos', function (Blueprint $table) {
            $table->string('tipo', 50)->default('V');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('interplayers_pedidos', function (Blueprint $table) {
            $table->dropColumn('tipo');
        });
    }
}
