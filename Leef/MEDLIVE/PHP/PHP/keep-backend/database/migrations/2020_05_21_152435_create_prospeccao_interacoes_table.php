<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateProspeccaoInteracoesTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('prospeccao_interacoes', function (Blueprint $table) {
            $table->bigIncrements('idinteracao');
            $table->datetime('datahora', 4);
            $table->text('interacao');
            $table->string('idprospect');
            $table->string('idestab_datasus')->nullable();
            $table->bigInteger('idusuario');
            $table->string('usuario', 50);
            $table->string('tipo', 50)->default('');
            $table->string('origem', 50)->default('');
            $table->string('forma_interacao', 50)->nullable();
            $table->string('etapa_funil', 50)->nullable();
            $table->string('contato_cargo', 50)->nullable();
            $table->string('contato_nome', 50)->nullable();
            $table->string('contato_email', 50)->nullable();
            $table->string('contato_telefone', 50)->nullable();
            $table->string('melhores_dias', 50)->nullable();
            $table->string('melhores_horarios', 50)->nullable();
            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();

            $table->foreign('idestab_datasus')->references('idestabelecimento')->on('datasus_estabelecimentos');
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
        Schema::dropIfExists('prospeccao_interacoes');
    }
}
