<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateSacChamadosTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('sac_chamados', function (Blueprint $table) {
            $table->bigIncrements('idsac');
            $table->bigInteger('idusuario');
            $table->bigInteger('idresponsavel')->nullable();            
            $table->bigInteger('recno_sa1');
            $table->bigInteger('recno_su5');
            $table->string('status');
            $table->string('motivo');
            $table->string('descricao');
            $table->string('origem');
            $table->string('solucao')->nullable();
            $table->text('relato');
            $table->decimal('vlr_devolucao', 14, 2)->nullable();
            $table->decimal('vlr_frete', 14, 2)->nullable(); 
            $table->decimal('vlr_tx_bancarias', 14, 2)->nullable(); 
            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();

            $table->foreign('idusuario')->references('idusuario')->on('usuarios');
            $table->foreign('idresponsavel')->references('idusuario')->on('usuarios');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('sac_chamados');
    }
}
