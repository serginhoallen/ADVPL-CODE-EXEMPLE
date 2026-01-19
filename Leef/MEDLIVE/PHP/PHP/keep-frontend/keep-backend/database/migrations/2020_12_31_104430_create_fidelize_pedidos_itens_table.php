<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateFidelizePedidosItensTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('fidelize_pedidos_itens', function (Blueprint $table) {
            $table->id();
            $table->bigInteger('idpedido');
            $table->string('ean');
            $table->integer('amount');
            $table->float('discount_percentage');
            $table->float('net_value');
            $table->boolean('monitored');
            $table->string('invoice_ean')->nullable();
            $table->integer('response_amount')->nullable();
            $table->float('unit_discount_percentage')->nullable();
            $table->float('unit_discount_value')->nullable();
            $table->float('unit_net_value')->nullable();
            $table->string('industry_consideration')->nullable();
            $table->string('wholesaler_consideration')->nullable();
            $table->float('percentage_discount_return')->nullable();
            $table->float('icms_percentage_transfer')->nullable();
            $table->float('source_product')->nullable();
            
            $table->timestamps(4);

            $table->foreign('idpedido')->references('id')->on('fidelize_pedidos');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('fidelize_pedidos_itens');
    }
}
