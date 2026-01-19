<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateCrmNucleosTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('crm_nucleos', function (Blueprint $table) {
            $table->bigIncrements('idnucleo');
            $table->string('nome', 50);
            $table->string('descricao', 100)->nullable();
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
        Schema::dropIfExists('crm_nucleos');
    }
}
