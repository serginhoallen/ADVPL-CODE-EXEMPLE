<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateRomaneiosItensTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('romaneios_itens', function (Blueprint $table) {
            $table->id();
            $table->string('chavenf');
            $table->string('notafiscal')->nullable();
            $table->bigInteger('recno_sf2')->nullable();
            $table->bigInteger('idromaneio');
            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();

            $table->foreign('idromaneio')->references('id')->on('romaneios');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('romaneios_itens');
    }
}
