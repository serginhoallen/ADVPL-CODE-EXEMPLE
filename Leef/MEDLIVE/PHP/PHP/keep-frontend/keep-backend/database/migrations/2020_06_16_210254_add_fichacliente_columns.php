<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddFichaclienteColumns extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('ficha_clientes', function (Blueprint $table) {
            $table->string('abatimposto', 1)->nullable();
            $table->string('liberapf', 1)->nullable()->default('N');
            $table->string('umvendida', 1)->nullable();
            $table->string('banco', 3)->nullable();
            $table->string('agencia', 50)->nullable();
            $table->string('conta', 50)->nullable();
            $table->string('jussembanco', 1)->nullable();
            $table->bigInteger('idprospect')->nullable();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('ficha_clientes', function (Blueprint $table) {
            $table->string('liberapf', 1)->nullable()->default(null)->change();
            $table->dropColumn('abatimposto');
            $table->dropColumn('liberapf');
            $table->dropColumn('umvendida');
            $table->dropColumn('banco');
            $table->dropColumn('agencia');
            $table->dropColumn('conta');
            $table->dropColumn('jussembanco');
            $table->dropColumn('idprospect');
        });
    }
}
