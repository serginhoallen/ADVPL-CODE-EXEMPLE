<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreatePedidosMonitorTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('pedidos_monitor', function (Blueprint $table) {
            $table->id();
            $table->string('filial', 4);
            $table->string('pedido', 6);
            $table->integer('recno_sa1');
            $table->integer('cod_status');
            $table->string('status', 30);
            $table->string('num_nf', 30)->nullable();
            $table->string('serie_nf', 5)->nullable();
            $table->string('chave_nf', 150)->nullable();
            $table->decimal('valor', 18, 2)->nullable();
            $table->integer('total_itens')->nullable();
            $table->integer('total_volumes')->nullable();
            $table->integer('recno_sa4')->nullable();
            $table->decimal('peso_bruto', 18, 4)->nullable();
            $table->decimal('peso_liquido', 18, 4)->nullable();
            $table->string('status_nota', 30)->nullable();
            $table->text('mensagem_nota')->nullable();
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
        Schema::dropIfExists('pedidos_monitor');
    }
}
