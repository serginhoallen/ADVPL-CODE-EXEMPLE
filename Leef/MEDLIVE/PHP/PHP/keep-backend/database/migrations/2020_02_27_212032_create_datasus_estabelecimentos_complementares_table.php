<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateDatasusEstabelecimentosComplementaresTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('datasus_estabelecimentos_complementares', function (Blueprint $table) {
            $table->bigIncrements('idestab_comlementar');
            $table->string('idestabelecimento');           
            $table->integer('idtipo_leito');
            $table->integer('alta_comp');
            $table->integer('qtd_existente');
            $table->integer('qtd_contratada');
            $table->integer('qtd_sus');

            $table->foreign('idtipo_leito')->references('idtipo_leito')->on('datasus_tipos_leitos');
            $table->foreign('idestabelecimento')->references('idestabelecimento')->on('datasus_estabelecimentos');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('datasus_estabelecimentos_complementares');
    }
}
