<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateTabelasGenericasRelTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('tabelas_genericas_rel', function (Blueprint $table) {
            $table->id();
            $table->bigInteger('idorigem');
            $table->bigInteger('iddestino');
            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();

            $table->foreign('idorigem')->references('id')->on('tabelas_genericas');
            $table->foreign('iddestino')->references('id')->on('tabelas_genericas');

            $table->unique(['idorigem','iddestino']);
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('tabelas_genericas_rel');
    }
}
