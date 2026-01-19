<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateDemandasTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('ia_demandas', function (Blueprint $table) {
            $table->bigIncrements('iddemanda');
            $table->bigInteger('idproduto')->unique();
            $table->string('pos_ipi', 100);
            $table->decimal('valor', 14, 2);
            $table->decimal('saldo', 14, 2);
            $table->decimal('qtd_enderecar', 14, 2);
            $table->decimal('qtd_entrada_prev', 14, 2);
            $table->decimal('qtd_pedido_venda', 14, 2);
            $table->decimal('qtd_reserva', 14, 2);
            $table->decimal('saldo_disponivel', 14, 2);
            $table->decimal('valor_disponivel', 14, 2);
            $table->date('ultima_compra')->nullable();
            $table->decimal('vlr_ult_compra', 14, 2)->nullable();
            $table->decimal('sugestao_compra', 14, 2)->nullable();
            $table->decimal('quantidade_compra', 14, 2)->nullable();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('ia_demandas');
    }
}
