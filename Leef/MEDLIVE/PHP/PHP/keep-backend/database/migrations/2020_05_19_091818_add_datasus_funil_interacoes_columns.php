<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\DB;

class AddDatasusFunilInteracoesColumns extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('datasus_funil_interacoes', function (Blueprint $table) {
            $table->string('tipo', 50)->default('');
            $table->string('origem', 50)->default('');
            $table->string('forma_interacao')->default('');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('datasus_funil_interacoes', function (Blueprint $table) {
            $table->dropColumn('tipo', 50);
            $table->dropColumn('origem', 50);
            $table->dropColumn('forma_interacao');
        });
    }
}
