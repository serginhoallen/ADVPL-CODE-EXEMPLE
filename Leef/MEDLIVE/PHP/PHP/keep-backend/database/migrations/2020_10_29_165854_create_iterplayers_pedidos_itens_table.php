<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateIterplayersPedidosItensTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('interplayers_pedidos_itens', function (Blueprint $table) {
            $table->id();
            $table->bigInteger('idpedido');
            $table->string('ean');
            $table->bigInteger('recno_sb1');
            $table->integer('quantidade');
            $table->integer('quantidade_atend')->nullable();
            $table->decimal('preco', 14, 3);
            $table->decimal('desconto', 14, 3)->nullable();
            $table->string('lote')->nullable();
            $table->integer('motivo_retorno')->nullable();

            $table->string('erro_proc')->nullable();
            $table->datetime('cancelamento', 4)->nullable();
            $table->datetime('devolucao', 4)->nullable();
            $table->integer('motivo_devolucao')->nullable();
            $table->integer('motivo_cancelamento')->nullable();

            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();

            $table->foreign('idpedido')->references('id')->on('interplayers_pedidos');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('interplayers_pedidos_itens');
    }
}
