<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateIaRecorrenciasMetricasTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('ia_recorrencias_metricas', function (Blueprint $table) {
            $table->bigIncrements('idmetrica');
            $table->date('data');
            $table->bigInteger('idcliente');
            $table->bigInteger('idproduto');
            $table->date('ult_compra');
            $table->integer('dias_ult_compra');
            $table->decimal('media_dias_compra', 6, 2);
            $table->integer('maior_dia');
            $table->decimal('freq_maior_dia', 6, 2);
            $table->integer('maior_dia_semana');
            $table->decimal('freq_maior_dia_semana', 6, 2);
            $table->integer('maior_semana');
            $table->decimal('freq_maior_semana', 6, 2);
            $table->integer('maior_quinzena');
            $table->decimal('freq_maior_quinzena', 6, 2);
            $table->string('perfil', 30);
            $table->bigInteger('idfabricante')->nullable();
            $table->bigInteger('idvendedor')->nullable();
            $table->bigInteger('idsegmento')->nullable();
            $table->decimal('ticket_medio', 14, 2);
            $table->decimal('qtd_media', 14, 2);
            $table->decimal('freq_compras_mes', 6, 2);

            $table->foreign('idcliente')->references('idcliente')->on('ia_clientes');
            $table->foreign('idproduto')->references('idproduto')->on('ia_produtos');
            $table->foreign('idfabricante')->references('idfabricante')->on('ia_fabricantes');
            $table->foreign('idvendedor')->references('idvendedor')->on('ia_recorrencias_vendedores');
            $table->foreign('idsegmento')->references('idsegmento')->on('ia_recorrencias_segmentos');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('ia_recorrencias_metricas');
    }
}
