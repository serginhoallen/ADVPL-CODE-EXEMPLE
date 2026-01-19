<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddSimfreteDocstransporteColumns extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('simfrete_docstransporte', function (Blueprint $table) {
            $table->string('cfop', 20)->nullable();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('simfrete_docstransporte', function (Blueprint $table) {
            $table->dropColumn('cfop');
        });
    }
}
