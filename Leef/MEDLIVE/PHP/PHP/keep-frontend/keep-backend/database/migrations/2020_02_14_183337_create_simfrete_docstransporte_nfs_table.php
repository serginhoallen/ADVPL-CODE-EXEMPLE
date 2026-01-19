<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateSimfreteDocstransporteNfsTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('simfrete_docstransporte_nfs', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->bigInteger('iddoc');
            $table->bigInteger('idnota');

            $table->unique(['iddoc', 'idnota']);
            $table->foreign('iddoc')->references('iddoc')->on('simfrete_docstransporte');
            $table->foreign('idnota')->references('idnota')->on('simfrete_notasfiscais');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('simfrete_docstransporte_nfs');
    }
}
