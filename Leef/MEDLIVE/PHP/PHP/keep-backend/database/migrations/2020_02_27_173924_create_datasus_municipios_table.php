<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateDatasusMunicipiosTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('datasus_municipios', function (Blueprint $table) {
            $table->integer('idmunicipio');
            $table->string('nome');
            $table->string('uf', 2);
            $table->string('cadastro', 1);
            $table->bigInteger('populacao')->nullable();
            
            $table->primary('idmunicipio');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('datasus_municipios');
    }
}
