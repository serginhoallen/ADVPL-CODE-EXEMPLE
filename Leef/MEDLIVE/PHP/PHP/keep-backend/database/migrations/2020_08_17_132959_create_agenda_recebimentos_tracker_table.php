<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateAgendaRecebimentosTrackerTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('agenda_recebimentos_tracker', function (Blueprint $table) {
            $table->id();
            $table->bigInteger('idagendamento');
            $table->bigInteger('idusuario')->nullable();
            $table->string('acao', 250);
            $table->timestamps(4);

            $table->foreign('idusuario')->references('idusuario')->on('usuarios');
            $table->foreign('idagendamento')->references('idagendamento')->on('agenda_recebimentos');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('agenda_recebimentos_tracker');
    }
}
