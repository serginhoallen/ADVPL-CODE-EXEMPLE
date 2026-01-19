<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreatePharmalinkPedidoItensTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('pharmalink_pedido_itens', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->bigInteger('idpedido')->nullable();
            $table->string('ean', 13)->nullable();
            $table->string('codProdPLK', 13)->nullable();
            $table->string('codProdDist', 13)->nullable();
            $table->integer('quantidadePedida')->nullable();
            $table->string('tipoEmbalagem', 3)->nullable();
            $table->integer('tipoDesconto')->nullable();
            $table->decimal('desconto', 14, 2)->nullable();
            $table->decimal('valorBrutoUnit', 14, 2)->nullable();
            $table->decimal('valorDescUnit', 14, 2)->nullable();
            $table->decimal('valorLiquidoUnit', 14, 2)->nullable();

            $table->foreign('idpedido')->references('id')->on('pharmalink_pedidos');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('pharmalink_pedido_itens');
    }
}
