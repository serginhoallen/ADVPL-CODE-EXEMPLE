<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateFichaClientesTrackerTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('ficha_clientes_tracker', function (Blueprint $table) {
            $table->bigIncrements('idtracker');
            $table->bigInteger('idficha');
            $table->bigInteger('idusuario')->nullable();
            $table->string('acao', 50);
            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();

            $table->foreign('idficha')->references('idficha')->on('ficha_clientes');
            $table->foreign('idusuario')->references('idusuario')->on('usuarios');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('ficha_clientes_tracker');
    }
}
