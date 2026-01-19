<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreatePharmalinkPedidosTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('pharmalink_pedidos', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->string('verLayout', 3)->nullable();
            $table->string('cnpjPedido', 14)->nullable();
            $table->string('cnpjEntrega', 14)->nullable();
            $table->integer('faturamento')->nullable();
            $table->integer('tipoPedido')->nullable();
            $table->string('origem', 6)->nullable();
            $table->string('controleProjeto', 4)->nullable();
            $table->string('codigoProjeto', 3)->nullable();
            $table->string('numeroPedidoPharmaLink', 10)->nullable();
            $table->string('numeroPedidoEletronico', 10)->nullable();
            $table->string('numeroPedidoCliente', 15)->nullable();
            $table->string('cnpjDistribuidor', 14)->nullable();
            $table->string('tipoPagamento', 2)->nullable();
            $table->string('codigoPrazoDeterminado', 4)->nullable();
            $table->integer('numeroDiasPrazo')->nullable();
            $table->integer('numeroPedidoPrincipa')->nullable();
            $table->date('dtGeraPedidoPDV', 8)->nullable();
            $table->time('hrGeraPedidoPDV', 6)->nullable();
            $table->date('dtGeraPedidoPLK', 8)->nullable();
            $table->time('hrGeraPedidoPLK', 6)->nullable();
            $table->date('dtEnvioArquivoPLK', 8)->nullable();
            $table->time('hrEnvioArquivoPLK', 6)->nullable();
            $table->date('dtFaturamentoPedido ', 8)->nullable();
            $table->integer('qtdeLinhasDeItens')->nullable();
            $table->integer('somaUnidades')->nullable();
            $table->decimal('valorBrutoPedido', 14, 2)->nullable();
            $table->decimal('valorLiquidoPedido', 14, 2)->nullable();
            $table->datetime('leitura', 4)->nullable();
            $table->datetime('retorno', 4)->nullable();
            $table->string('pedidoProtheus')->nullable();
            $table->string('notaProtheus')->nullable();
            $table->string('mensagem')->nullable();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('pharmalink_pedidos');
    }
}
