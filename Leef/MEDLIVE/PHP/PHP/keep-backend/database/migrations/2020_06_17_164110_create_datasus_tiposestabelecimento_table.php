<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateDatasusTiposestabelecimentoTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('datasus_tiposestabelecimento', function (Blueprint $table) {
            $table->string('codigo', 50);
            $table->string('descricao', 200);
            $table->string('codseg_protheus', 200)->nullable();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('datasus_tiposestabelecimento');
    }
}
