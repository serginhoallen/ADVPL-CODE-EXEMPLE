<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateAgendamentosNfsFabricanteTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('agendamentos_nfs_fabricante', function (Blueprint $table) {
            $table->bigIncrements('idagendamento');
            $table->string('codigo');
            $table->string('loja');
            $table->string('descricao');
            $table->string('produtos')->nullable();
            $table->string('recorrencia', 1);
            $table->text('destinatario');
            $table->text('copia')->nullable();
            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('agendamentos_nfs_fabricante');
    }
}
