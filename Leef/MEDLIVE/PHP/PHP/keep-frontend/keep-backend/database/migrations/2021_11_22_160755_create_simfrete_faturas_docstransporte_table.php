<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateSimfreteFaturasDocstransporteTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('simfrete_docstransporte_faturas', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->bigInteger('iddoc');
            $table->bigInteger('idfatura');

            $table->unique(['iddoc', 'idfatura']);
            $table->foreign('iddoc')->references('iddoc')->on('simfrete_docstransporte');
            $table->foreign('idfatura')->references('id')->on('simfrete_faturas');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('simfrete_docstransporte_faturas');
    }
}
