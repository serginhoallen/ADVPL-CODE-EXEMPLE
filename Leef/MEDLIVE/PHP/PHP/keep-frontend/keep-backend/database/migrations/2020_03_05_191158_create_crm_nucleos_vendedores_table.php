<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateCrmNucleosVendedoresTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('crm_nucleos_vendedores', function (Blueprint $table) {
            $table->bigIncrements('idnucleo_vendedor');
            $table->string('codigo_protheus', 6);
            $table->bigInteger('idnucleo');
            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();

            $table->foreign('idnucleo')->references('idnucleo')->on('crm_nucleos');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('crm_nucleos_vendedores');
    }
}
