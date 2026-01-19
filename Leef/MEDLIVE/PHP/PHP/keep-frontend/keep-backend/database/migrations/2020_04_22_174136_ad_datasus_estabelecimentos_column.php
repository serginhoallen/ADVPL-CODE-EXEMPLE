<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AdDatasusEstabelecimentosColumn extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('datasus_estabelecimentos', function (Blueprint $table) {
            $table->string('etapa_funil', 30)->default('Não Contatado');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('datasus_estabelecimentos', function (Blueprint $table) {
            $table->dropDefaultConstraint('etapa_funil');
            $table->dropColumn('etapa_funil');
        });
    }
}
