<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateIterplayersPedidosTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('interplayers_pedidos', function (Blueprint $table) {
            $table->id();
            $table->string('fornecedor');
            $table->string('cnpj_cliente');
            $table->string('cnpj_distribuidor');
            $table->datetime('data', 4);
            $table->datetime('data_programada', 4);
            $table->string('cotacao_erp')->nullable();
            $table->string('pedido_cliente')->nullable();
            $table->string('pedido_portal')->nullable();
            $table->string('nf')->nullable();
            $table->string('serie')->nullable();

            //Campos de controle
            $table->datetime('envio_prepedido', 4)->nullable();
            $table->datetime('ret_pedido', 4)->nullable();
            $table->datetime('envio_retorno', 4)->nullable();
            $table->datetime('envio_nf', 4)->nullable();
            $table->datetime('envio_cancel', 4)->nullable();
            $table->datetime('envio_devolucao', 4)->nullable();
            $table->datetime('atualizado_erp', 4)->nullable();
            $table->datetime('alterado', 4)->nullable();

            $table->string('status')->nullable();
            $table->string('erro_proc')->nullable();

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
        Schema::dropIfExists('interplayers_pedidos');
    }
}
