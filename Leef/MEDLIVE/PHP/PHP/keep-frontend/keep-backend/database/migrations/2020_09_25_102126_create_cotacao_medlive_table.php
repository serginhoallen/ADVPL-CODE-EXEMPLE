<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateCotacaoMedliveTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('cotacao_medlive', function (Blueprint $table) {
            $table->string("idmedlive", 50);
            $table->string("cliente", 70)->nullable();
            $table->string("cnpj", 20)->nullable();
            $table->string("uf", 2)->nullable();
            $table->string("processo", 15)->nullable();
            $table->datetime("data_lancamento", 4)->nullable();
            $table->datetime("data_disputa", 4)->nullable();
            $table->integer("numero_casas_decimais")->nullable();
            $table->string("modalidade", 255)->nullable();
            $table->string("url", 255)->nullable();
            $table->string("preco_venda", 2)->nullable();
            $table->string("empresa", 4)->nullable();
            $table->string("lote", 10)->nullable();
            $table->integer("item")->nullable();
            $table->integer("qtde")->nullable();
            $table->string("codigo", 50)->nullable();
            $table->string("descritivo", 255)->nullable();
            $table->decimal("valor_compra", 18, 2)->nullable();
            $table->decimal("mc", 18, 2)->nullable();
            $table->decimal("valor_referencia", 18, 2)->nullable();
            $table->decimal("valor_inicial", 18, 2)->nullable();
            $table->decimal("valor_total_max", 18, 2)->nullable();
            $table->decimal("valor_minimo", 18, 2)->nullable();
            $table->decimal("valor_total_min", 18, 2)->nullable();

            $table->primary("idmedlive");
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('cotacao_medlive');
    }
}
