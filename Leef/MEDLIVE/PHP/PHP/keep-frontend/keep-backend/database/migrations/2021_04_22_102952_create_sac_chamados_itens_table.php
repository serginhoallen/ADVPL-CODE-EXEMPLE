<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateSacChamadosItensTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('sac_chamados_itens', function (Blueprint $table) {
            $table->id();
            $table->string('cod_produto', 50);
            $table->integer('quantidade');
            $table->decimal('vlr_unit', 18, 2);
            $table->decimal('vlr_total', 18, 2);
            $table->integer('recno_sb1');
            $table->bigInteger('idsac');
            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();

            $table->foreign('idsac')->references('idsac')->on('sac_chamados');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('sac_chamados_itens');
    }
}
