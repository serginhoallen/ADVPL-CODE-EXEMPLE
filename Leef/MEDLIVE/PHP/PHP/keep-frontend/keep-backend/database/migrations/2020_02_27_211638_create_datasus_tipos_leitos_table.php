<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateDatasusTiposLeitosTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('datasus_tipos_leitos', function (Blueprint $table) {
            $table->integer('idtipo_leito');
            $table->string('descricao');
            $table->integer('tipo');

            $table->primary('idtipo_leito');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('datasus_tipos_leitos');
    }
}
