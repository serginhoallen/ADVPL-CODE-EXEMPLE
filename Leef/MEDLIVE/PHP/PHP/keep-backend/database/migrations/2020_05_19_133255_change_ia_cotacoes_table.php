<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class ChangeIaCotacoesTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('ia_cotacao', function (Blueprint $table) {
            $table->string('cotacao_ganha', 1)->nullable()->change();          
            $table->decimal('preco_ganho', 14, 4)->nullable()->change();         
            $table->string('marca_concorrencia', 150)->nullable()->change(); 
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        //
    }
}
