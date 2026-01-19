<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateDatasusEspecialidadesTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('datasus_especialidades', function (Blueprint $table) {
            $table->bigIncrements('idespecialidade');
            $table->string('descricao');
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
        Schema::dropIfExists('datasus_especialidades');
    }
}
