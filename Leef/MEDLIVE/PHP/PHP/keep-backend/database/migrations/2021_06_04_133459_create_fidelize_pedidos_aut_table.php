<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateFidelizePedidosAutTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('fidelize_pedidos_aut', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->bigInteger('idfidelize')->nullable();
            $table->string('client_identification')->nullable();
            $table->string('wholesaler')->nullable();
            $table->string('client_code')->nullable();
            $table->string('commercial_condition')->nullable();
            $table->string('status')->nullable();
            $table->integer('total_products')->nullable();
            $table->float('total_value')->nullable();
            $table->string('cotacao_erp')->nullable();
            $table->string('pedido_erp')->nullable();
            $table->string('nf_erp')->nullable();
            $table->string('filial_erp')->nullable();
            $table->boolean('need_cancel')->nullable();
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
        Schema::dropIfExists('fidelize_pedidos_aut');
    }
}
