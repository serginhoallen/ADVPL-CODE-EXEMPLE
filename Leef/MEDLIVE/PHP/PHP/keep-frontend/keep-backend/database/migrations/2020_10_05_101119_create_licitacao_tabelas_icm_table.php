<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateLicitacaoTabelasIcmTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('licitacao_tabelas_icm', function (Blueprint $table) {
            $table->id();
            $table->string('tributacao', 50);
            $table->decimal('rs', 12, 2);
            $table->decimal('sc', 12, 2);
            $table->decimal('pr', 12, 2);
            $table->decimal('sp', 12, 2);
            $table->decimal('es', 12, 2);
            $table->decimal('mt', 12, 2);
            $table->decimal('ms', 12, 2);
            $table->decimal('go', 12, 2);
            $table->decimal('df', 12, 2);
            $table->decimal('ac', 12, 2);
            $table->decimal('al', 12, 2);
            $table->decimal('am', 12, 2);
            $table->decimal('ap', 12, 2);
            $table->decimal('ba', 12, 2);
            $table->decimal('ce', 12, 2);
            $table->decimal('ma', 12, 2);
            $table->decimal('mg', 12, 2);
            $table->decimal('ro', 12, 2);
            $table->decimal('pe', 12, 2);
            $table->decimal('pi', 12, 2);
            $table->decimal('rn', 12, 2);
            $table->decimal('rj', 12, 2);
            $table->decimal('se', 12, 2);
            $table->decimal('to', 12, 2);
            $table->decimal('pb', 12, 2);
            $table->decimal('pa', 12, 2);
            $table->datetime('deleted_at', 4)->nullable();
            $table->timestamps(4);
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('licitacao_tabelas_icm');
    }
}
