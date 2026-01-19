<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateBiFaturamentoDivergenteTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('bi_faturamento_divergente', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->string('filial');
            $table->string('pedido')->nullable();
            $table->string('vendedor')->nullable();
            $table->string('notafiscal')->nullable();
            $table->string('codcliente')->nullable();
            $table->string('loja')->nullable();
            $table->string('cliente')->nullable();
            $table->string('segmento')->nullable();
            $table->string('codproduto')->nullable();
            $table->string('armazem')->nullable();
            $table->string('emissao')->nullable();
            $table->integer('qtd_pedido')->nullable();
            $table->decimal('vlr_unit')->nullable();
            $table->integer('qtd_faturada')->nullable();
            $table->integer('qtd_cancelada')->nullable();
            $table->integer('qtd_coletada')->nullable();
            $table->integer('saldo')->nullable();
            $table->decimal('vlrsaldo', 18, 2)->nullable();
            $table->integer('recno_sd2')->nullable();
            $table->timestamps(4);

            $table->index(['filial','pedido']);
            $table->index('pedido');
            $table->index('notafiscal');
            $table->index('codproduto');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('bi_faturamento_divergente');
    }
}
