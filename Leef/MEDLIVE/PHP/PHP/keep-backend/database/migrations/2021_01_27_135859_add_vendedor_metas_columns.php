<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddVendedorMetasColumns extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('crm_vendedores_metas', function (Blueprint $table) {
            $table->bigInteger('idnucleo')->nullable()->change();
            $table->string('tipo', 1)->nullable();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('crm_vendedores_metas', function (Blueprint $table) {
            $table->bigInteger('idnucleo')->change();
            $table->dropColumn('tipo');
        });
    }
}
