<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateCrmNucleosMetasTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('crm_nucleos_metas', function (Blueprint $table) {
            $table->bigIncrements('idnucleo_meta');
            $table->bigInteger('idnucleo');
            $table->date('periodo');
            $table->decimal('meta', 14, 2);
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
        Schema::dropIfExists('crm_nucleos_metas');
    }
}
