<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateFidelizePedidosItensAutTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('fidelize_pedidos_itens_aut', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->bigInteger('grouped_order_id');
            $table->string('ean');
            $table->integer('ordered_quantity');
            $table->integer('response_quantity');
            $table->float('wholesaler_discount')->nullable();
            $table->float('order_discount')->nullable();
            $table->float('unit_net_price')->nullable();
            $table->float('total_value')->nullable();
            $table->integer('industry_order_code')->nullable();
            $table->string('product_reason')->nullable();
            $table->string('product_reason_detail')->nullable();
            $table->bigInteger('recno_sub')->nullable();
            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();

            $table->foreign('grouped_order_id')->references('id')->on('fidelize_pedidos_aut');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('fidelize_pedidos_itens_aut');
    }
}
