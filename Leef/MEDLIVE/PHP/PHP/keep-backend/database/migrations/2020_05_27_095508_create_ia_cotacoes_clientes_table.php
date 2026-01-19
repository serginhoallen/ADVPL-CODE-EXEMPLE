<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateIaCotacoesClientesTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('ia_cotacoes_clientes', function (Blueprint $table) {
            $table->bigIncrements('idcotacao');
            $table->bigInteger('idinteracao');
            $table->bigInteger('idproduto');
            $table->bigInteger('idcliente');
            $table->bigInteger('idcampanha')->nullable();             
            $table->bigInteger('quantidade');         
            $table->decimal('preco', 14, 4);  
            $table->string('situacao', 1);           
            $table->decimal('preco_ganho', 14, 4)->nullable();         
            $table->string('marca_concorrencia', 150)->nullable();
            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();

            $table->foreign('idinteracao')->references('idinteracao')->on('ia_clientes_interacoes');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('ia_cotacoes_clientes');
    }
}
