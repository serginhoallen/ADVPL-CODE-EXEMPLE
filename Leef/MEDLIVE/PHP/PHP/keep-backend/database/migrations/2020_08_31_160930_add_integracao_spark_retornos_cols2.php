<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddIntegracaoSparkRetornosCols2 extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('integracao_spark_retornos', function (Blueprint $table) {
            $table->datetime('etiqueta_imp', 4)->nullable();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('integracao_spark_retornos', function (Blueprint $table) {
            $table->dropColumn('etiqueta_imp');
        });
    }
}
