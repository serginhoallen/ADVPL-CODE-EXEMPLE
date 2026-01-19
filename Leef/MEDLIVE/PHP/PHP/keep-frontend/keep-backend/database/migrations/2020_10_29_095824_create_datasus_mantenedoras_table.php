<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateDatasusMantenedorasTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('datasus_mantenedoras', function (Blueprint $table) {
            $table->string('cnpj', 30)->primary();
            $table->string('razao_social', 500)->nullable();
            $table->string('logradouro', 500)->nullable();
            $table->string('bairro', 500)->nullable();
            $table->string('cep', 50)->nullable();
            $table->string('telefone', 50)->nullable();
            $table->integer('idmunicipio')->nullable();
            $table->bigInteger('idnatureza')->nullable();
            $table->string('data_atualizacao', 50)->nullable();

            $table->foreign('idnatureza')->references('idnatureza')->on('datasus_naturezas_juridicas');
            $table->foreign('idmunicipio')->references('idmunicipio')->on('datasus_municipios');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('datasus_mantenedoras');
    }
}
