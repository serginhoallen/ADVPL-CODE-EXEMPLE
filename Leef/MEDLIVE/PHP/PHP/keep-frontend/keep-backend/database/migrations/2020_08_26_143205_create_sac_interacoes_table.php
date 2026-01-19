<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateSacInteracoesTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('sac_interacoes', function (Blueprint $table) {
            $table->bigIncrements('idinteracao');
            $table->bigInteger('idusuario');
            $table->bigInteger('idsac');            
            $table->text('descricao');            
            $table->boolean('editado');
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
        Schema::dropIfExists('sac_interacoes');
    }
}
