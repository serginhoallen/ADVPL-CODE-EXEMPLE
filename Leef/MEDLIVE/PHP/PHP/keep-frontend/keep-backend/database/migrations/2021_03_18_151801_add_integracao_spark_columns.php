<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddIntegracaoSparkColumns extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('integracao_spark', function (Blueprint $table) {
            $table->string('lote_protheus')->nullable();
            $table->integer('validade_curta')->nullable();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('integracao_spark', function (Blueprint $table) {
            $table->dropColumn('lote_protheus');
            $table->dropColumn('validade_curta');
        });
    }
}
