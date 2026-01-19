<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddDespesaColumns extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('despesas_aprovadores', function (Blueprint $table) {
            $table->text('observacao')->nullable();
        });

        Schema::table('despesas', function (Blueprint $table) {
            $table->integer('rateio')->nullable();
        });

        Schema::table('usuarios', function (Blueprint $table) {
            $table->boolean('adminDespesas')->default(false);
        });
   }

     public function down()
    {
        Schema::table('despesas_aprovadores', function (Blueprint $table) {
            $table->dropColumn(['observacao']);
        });
        Schema::table('despesas', function (Blueprint $table) {
            $table->dropColumn(['rateio']);
        });
        Schema::table('usuarios', function (Blueprint $table) {
            $table->dropColumn('adminDespesas');
        });
   }
}
