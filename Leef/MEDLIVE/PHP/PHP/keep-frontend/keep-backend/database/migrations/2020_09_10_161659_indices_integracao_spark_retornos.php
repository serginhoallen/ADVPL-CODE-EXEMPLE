<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class IndicesIntegracaoSparkRetornos extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('integracao_spark_retornos', function (Blueprint $table) {
            $table->datetime('deleted_at', 4)->nullable();

            $table->index('notafiscal', 'idx_01');
            $table->index(['filial','pedido'], 'idx_02');
            $table->index('deleted_at', 'idx_03');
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
            $table->dropIndex('idx_01');
            $table->dropIndex('idx_02');
            $table->dropIndex('idx_03');
            $table->dropSoftDeletes();
        });
    }
}
