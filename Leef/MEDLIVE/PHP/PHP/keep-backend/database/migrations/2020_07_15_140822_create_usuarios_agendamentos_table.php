<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateUsuariosAgendamentosTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('usuarios_agendamentos', function (Blueprint $table) {
            $table->bigIncrements('idagendamento');
            $table->bigInteger('idusuario');
            $table->datetime('inicio', 4);
            $table->datetime('fim', 4);
            $table->boolean('timed');
            $table->string('cor', 20)->nullable();
            $table->string('assunto', 200);
            $table->text('descricao')->nullable();
            $table->string('tipo_agendamento', 1);
            $table->integer('recno_sa1')->nullable();
            $table->integer('recno_sus')->nullable();
            $table->string('meio_comunicacao', 50)->nullable();
            $table->string('nome', 100)->nullable();
            $table->string('cargo', 100)->nullable();
            $table->string('setor', 100)->nullable();
            $table->text('conclusao')->nullable();
            $table->date('prox_visita')->nullable();
            $table->boolean('finalizado')->nullable();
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
        Schema::dropIfExists('usuarios_agendamentos');
    }
}
