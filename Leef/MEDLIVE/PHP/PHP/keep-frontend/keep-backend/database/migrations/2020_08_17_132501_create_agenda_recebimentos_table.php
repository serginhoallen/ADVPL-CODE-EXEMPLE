<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateAgendaRecebimentosTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('agenda_recebimentos', function (Blueprint $table) {
            $table->bigIncrements('idagendamento');
            $table->bigInteger('recno_sf1');
            $table->datetime('data_prevista', 4)->nullable();
            $table->string('status_code', 1);
            $table->string('status', 30);
            $table->text('observacoes')->nullable();
            $table->string('transportadora', 100)->nullable();
            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('agenda_recebimentos');
    }
}
