<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateFidelizePedidosTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('fidelize_pedidos', function (Blueprint $table) {
            $table->bigInteger('id')->primary();
            $table->string('order_code');
            $table->string('industry_code');
            $table->string('customer_code');   
            $table->boolean('is_free_good_discount');
            $table->string('wholesaler_order_code')->nullable();
            $table->string('order_payment_term')->nullable();
            $table->string('reason')->nullable();
            $table->string('consideration')->nullable();     
            $table->datetime('processed_at', 4)->nullable();   
            $table->datetime('invoice_at', 4)->nullable(); 
            $table->datetime('delivery_forecast_at', 4)->nullable();  
            $table->datetime('response_send_at', 4)->nullable();
            $table->datetime('invoice_send_at', 4)->nullable();
            $table->datetime('cancel_send_at', 4)->nullable();
            $table->datetime('rejected_at', 4)->nullable(); 
            $table->bigInteger('recno_sua')->nullable();
            $table->bigInteger('recno_sc5')->nullable();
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
        Schema::dropIfExists('fidelize_pedidos');
    }
}
