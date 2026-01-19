<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddCotacaoMedliveColumns extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('cotacao_medlive', function (Blueprint $table) {
            $table->string('codigo_original', 50)->nullable();
            $table->integer('cotacao')->nullable();
            $table->string('idlicitasys')->nullable();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('cotacao_medlive', function (Blueprint $table) {
            $table->dropColumn('codigo_original');
            $table->dropColumn('revisao');
            $table->dropColumn('idlicitasys');
        });
    }
}
