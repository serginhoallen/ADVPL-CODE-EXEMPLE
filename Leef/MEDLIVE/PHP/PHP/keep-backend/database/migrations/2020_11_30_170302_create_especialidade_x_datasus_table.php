<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateEspecialidadeXDatasusTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('especialidade_x_datasus', function (Blueprint $table) {
            $table->id();
            $table->bigInteger('idespecialidade_medlive');
            $table->bigInteger('idespecialidade_datasus');
            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();

            $table->foreign('idespecialidade_medlive')->references('id')->on('especialidades');
            $table->foreign('idespecialidade_datasus')->references('idespecialidade')->on('datasus_especialidades');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('especialidade_x_datasus');
    }
}
