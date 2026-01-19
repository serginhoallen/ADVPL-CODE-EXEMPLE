<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateWSProtheusLogsTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('ws_protheus_logs', function (Blueprint $table) {
            $table->bigIncrements('idlog');
            $table->string('operacao', 50);
            $table->string('parametros', 1000);
            $table->string('erro', 1)->nullable();
            $table->datetime('dataini', 4);
            $table->datetime('datafim', 4)->nullable();
            $table->string('chave')->nullable();
            $table->string('dados', 2000)->nullable();
            $table->string('mensagem', 2000)->nullable();

            $table->index(['operacao','chave'], 'idx_01');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('ws_protheus_logs');
    }
}
