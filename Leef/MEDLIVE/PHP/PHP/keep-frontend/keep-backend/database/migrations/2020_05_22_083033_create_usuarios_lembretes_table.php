<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateUsuariosLembretesTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('usuarios_lembretes', function (Blueprint $table) {
            $table->bigIncrements('idlembrete');
            $table->bigInteger('idusuario');
            $table->datetime('agendado_para', 4);
            $table->text('lembrete');
            $table->string('executado', 1)->nullable();
            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();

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
        Schema::dropIfExists('usuarios_lembretes');
    }
}
