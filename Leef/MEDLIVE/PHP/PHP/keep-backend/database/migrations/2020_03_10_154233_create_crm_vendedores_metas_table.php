<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateCrmVendedoresMetasTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('crm_vendedores_metas', function (Blueprint $table) {
            $table->bigIncrements('idvendedor_meta');
            $table->string('codigo_protheus', 6);
            $table->date('periodo');
            $table->decimal('meta', 14, 2);
            $table->bigInteger('idnucleo');
            $table->decimal('faturado', 14, 2)->nullable();
            $table->date('data_fechamento')->nullable();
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
        Schema::dropIfExists('crm_vendedores_metas');
    }
}
