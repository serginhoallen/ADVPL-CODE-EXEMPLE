<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateCotacaoLicitasysTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('cotacao_licitasys', function (Blueprint $table) {
            $table->string("idcotacao_licitasys", 50);
            $table->string("regiao", 2)->nullable();
            $table->string("idlicitasys", 255)->nullable();
            $table->string("cnpj", 20)->nullable();
            $table->string("licitador", 255)->nullable();
            $table->string("uf", 2)->nullable();
            $table->string("municipio", 70)->nullable();
            $table->string("populacao_municipal", 100)->nullable();
            $table->string("classificacao_licitador", 70)->nullable();
            $table->string("numero_edital", 15)->nullable();
            $table->string("numero_processo", 50)->nullable();
            $table->string("objeto", 255)->nullable();
            $table->string("modalidade", 255)->nullable();
            $table->string("nome_site", 255)->nullable();
            $table->text("url_site")->nullable();
            $table->string("identificador", 255)->nullable();
            $table->string("tipo", 60)->nullable();
            $table->string("contem_itens_mand_jud", 15)->nullable();
            $table->datetime("prazo_edital", 4)->nullable();
            $table->datetime("dthr_certame", 4)->nullable();
            $table->text("obs_edital")->nullable();
            $table->integer("lote")->nullable();
            $table->integer("item")->nullable();
            $table->text("produto_licitado")->nullable();
            $table->text("complemento")->nullable();
            $table->decimal("quantidade", 18, 2)->nullable();
            $table->decimal("preco_ref_unitario", 18, 2)->nullable();
            $table->decimal("preco_ref_total", 18, 2)->nullable();
            $table->string("mandado_judicial", 15)->nullable();
            $table->string("numero_edital_original", 15)->nullable();
            $table->string("produto_candidato", 255)->nullable();
            $table->string("descricao", 255)->nullable();
            $table->string("formato", 40)->nullable();
            $table->string("caracteristicas", 60)->nullable();
            $table->string("apresentacao", 60)->nullable();
            $table->string("via_administracao", 60)->nullable();
            $table->decimal("preco_unitario_cliente", 18, 2)->nullable();
            $table->decimal("montante_oportunidade", 18, 2)->nullable();
            $table->string("codigo_produto", 60)->nullable();
            $table->string("fornecedor", 80)->nullable();
            $table->string("grupo", 80)->nullable();
            $table->text("comentario")->nullable();
            $table->string("substancia", 255)->nullable();
            $table->string("verificar", 255)->nullable();
            $table->string("classificacao_abc", 255)->nullable();
            $table->string("codigo_item_padrao", 255)->nullable();
            $table->decimal("quantidade_original", 18, 2)->nullable();
            $table->integer("prazo_validade_contrato")->nullable();
            $table->string("conversao", 255)->nullable();
            $table->integer("repeticao")->nullable();
            $table->string("exclusivo_epp", 15)->nullable();

            $table->primary("idcotacao_licitasys");
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('cotacao_licitasys');
    }
}
