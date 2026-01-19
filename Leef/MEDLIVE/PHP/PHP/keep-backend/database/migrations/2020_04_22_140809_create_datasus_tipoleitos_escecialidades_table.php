<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateDatasusTipoleitosEscecialidadesTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('datasus_tipoleitos_especialidades', function (Blueprint $table) {
            $table->increments('idtipoleit_espec');
            $table->bigInteger('idespecialidade');
            $table->integer('idtipo_leito');
            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();

            $table->foreign('idespecialidade')->references('idespecialidade')->on('datasus_especialidades');
            $table->foreign('idtipo_leito')->references('idtipo_leito')->on('datasus_tipos_leitos');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('datasus_tipoleitos_especialidades');
    }
}
