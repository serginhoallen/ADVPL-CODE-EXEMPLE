<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddPhrmalinkPedidosColumns extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('pharmalink_pedidos', function (Blueprint $table) {
            $table->string('cotacaoProtheus')->nullable();
            $table->datetime('env_cancelamento', 4)->nullable();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('pharmalink_pedidos', function (Blueprint $table) {
            $table->dropColumn('cotacaoProtheus');
            $table->dropColumn('env_cancelamento');
        });
    }
}
