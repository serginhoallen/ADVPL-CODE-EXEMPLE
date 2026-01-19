<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateAbcfarmaProdutosTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('abcfarma_produtos', function (Blueprint $table) {
            $table->biginteger("id_produto")->unique();
            $table->string("ean");
            $table->string("registro_anvisa")->nullable();
            $table->string("ggrem")->nullable();
            $table->string("nome")->nullable();
            $table->string("descricao")->nullable();
            $table->string("composicao")->nullable();
            $table->float("qtd_embalagem")->nullable();
            $table->float("pf_20")->nullable();
            $table->float("pmc_20")->nullable();
            $table->float("pf_18")->nullable();
            $table->float("pmc_18")->nullable();
            $table->float("pf_17")->nullable();
            $table->float("pmc_17")->nullable();
            $table->float("pf_17_5")->nullable();
            $table->float("pmc_17_5")->nullable();
            $table->float("pf_12")->nullable();
            $table->float("pmc_12")->nullable();
            $table->float("pf_0")->nullable();
            $table->float("pmc_0")->nullable();
            $table->float("percentual_ipi")->nullable();
            $table->string("data_vigencia")->nullable();
            $table->string("novo")->nullable();
            $table->string("variacao_preco")->nullable();
            $table->float("pf_17_alc")->nullable();
            $table->float("pmc_17_alc")->nullable();
            $table->float("pf_17_5_alc")->nullable();
            $table->float("pmc_17_5_alc")->nullable();
            $table->float("pf_18_alc")->nullable();
            $table->float("pmc_18_alc")->nullable();
            $table->string("ncm")->nullable();
            $table->string("id_tarja")->nullable();
            $table->string("classe_terapeutica")->nullable();
            $table->string("portaria_344_98")->nullable();
            $table->string("produto_referencia")->nullable();
            $table->string("cas")->nullable();
            $table->string("dcb")->nullable();
            $table->string("atc_code")->nullable();
            $table->string("cap")->nullable();
            $table->string("confaz_87")->nullable();
            $table->string("tiss_tuss")->nullable();
            $table->string("cest")->nullable();
            $table->string("id_fabricante")->nullable();
            $table->string("nome_fabricante")->nullable();
            $table->string("id_lcct")->nullable();
            $table->string("descricao_lista")->nullable();
            $table->string("id_regime_preco")->nullable();
            $table->string("descricao_regime_preco")->nullable();
            $table->string("id_tipo_produto")->nullable();
            $table->string("descricao_tipo_produto")->nullable();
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
        Schema::dropIfExists('abcfarma_produtos');
    }
}
