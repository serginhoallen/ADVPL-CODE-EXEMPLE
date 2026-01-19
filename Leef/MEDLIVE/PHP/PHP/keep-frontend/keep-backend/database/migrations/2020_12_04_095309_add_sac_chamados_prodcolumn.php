<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddSacChamadosProdcolumn extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('sac_chamados', function (Blueprint $table) {
            $table->bigInteger('recno_sb1')->nullable();
            $table->string('produto')->nullable();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('sac_chamados', function (Blueprint $table) {
            $table->dropColumn('recno_sb1');
            $table->dropColumn('produto');
        });
    }
}
