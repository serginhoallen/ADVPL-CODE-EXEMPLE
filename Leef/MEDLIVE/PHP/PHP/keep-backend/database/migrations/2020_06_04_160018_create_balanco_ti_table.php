<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateBalancoTiTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('balanco_ti', function (Blueprint $table) {
            $table->bigIncrements('idbalanco');
            $table->bigInteger('idusuario');
            $table->datetime('dt_ini', 4);
            $table->datetime('dt_fim', 4);
            $table->decimal('valor', 14, 2);
            $table->integer('recorrencia');
            $table->string('status', 50);
            $table->string('tipo', 100);
            $table->string('ccusto', 150);
            $table->string('equipe', 100);            
            $table->string('operacao', 100);            
            $table->string('descricao', 150);            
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
        Schema::dropIfExists('balanco_ti');
    }
}
