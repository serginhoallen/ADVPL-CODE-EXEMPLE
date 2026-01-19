<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateFichaClientesTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('ficha_clientes', function (Blueprint $table) {
            $table->bigIncrements('idficha');
            $table->bigInteger('idusuario');
            $table->string('razao_social', 100);
            $table->string('fantasia', 100);
            $table->string('cnpjcpf', 14);
            $table->string('insc_estadual', 50)->nullable();
            $table->string('codigo_protheus', 50)->nullable();
            $table->string('endereco', 255);
            $table->string('bairro', 50);
            $table->string('cod_cidade', 50);
            $table->string('cidade', 100);
            $table->string('uf', 2);
            $table->string('cep', 10);
            $table->string('site', 200)->nullable();
            $table->string('nome_cont_com', 50)->nullable();
            $table->string('cargo_cont_com', 50)->nullable();
            $table->string('fone_cont_com', 50)->nullable();
            $table->string('email_cont_com', 100)->nullable();
            $table->string('nome_cont_fin', 50)->nullable();
            $table->string('cargo_cont_fin', 50)->nullable();
            $table->string('fone_cont_fin', 50)->nullable();
            $table->string('email_cont_fin', 100)->nullable();
            $table->string('email_xml', 100);
            $table->string('email_cobranca', 100);
            $table->string('contribuinte', 1);
            $table->string('subst_tributaria', 1);
            $table->string('cod_suframa', 1);
            $table->string('grupo_trib', 10);
            $table->string('natureza', 100);
            $table->integer('leitos');
            $table->integer('atend_sus');
            $table->integer('atend_priv');
            $table->integer('atend_plano');
            $table->string('referencia', 100);
            $table->string('compra_mensal', 300);
            $table->string('banco_sangue', 1);
            $table->string('nefrologia', 1);
            $table->string('pronto_socorro', 1);
            $table->string('possui_uti', 1);
            $table->string('bloco_cirurgico', 1);
            $table->string('oncologia', 1);
            $table->string('fornecedor_1')->nullable();
            $table->integer('fornecedor_perc_1')->nullable();
            $table->decimal('fornecedor_valor_1', 14, 2)->nullable();
            $table->string('fornecedor_2')->nullable();
            $table->integer('fornecedor_perc_2')->nullable();
            $table->decimal('fornecedor_valor_2', 14, 2)->nullable();
            $table->string('fornecedor_3')->nullable();
            $table->integer('fornecedor_perc_3')->nullable();
            $table->decimal('fornecedor_valor_3', 14, 2)->nullable();
            $table->string('vendedor_interno', 10);
            $table->string('vendedor_externo', 10)->nullable();
            $table->string('segmento', 6);
            $table->string('bionexo', 1);
            $table->string('cod_tipo', 1)->nullable();
            $table->string('tipo', 50)->nullable();
            $table->string('cod_conta', 50)->nullable();
            $table->string('desc_conta', 50)->nullable();
            $table->string('risco', 1);
            $table->string('class_vend', 1);
            $table->decimal('limite_cred', 14, 2)->nullable();
            $table->string('possui_pedido');
            $table->decimal('valor_pedido', 14, 2)->nullable();
            $table->string('prazo', 50)->nullabel();
            $table->string('grupo_cliente', 10)->nullable();
            $table->string('liber_cadastro', 1)->nullable();
            $table->string('liber_comercial', 1)->nullable();
            $table->string('liber_tecnica', 1)->nullable();
            $table->string('liber_financeira', 1)->nullable();
            $table->string('liber_fiscal', 1)->nullable();
            $table->text('observacoes')->nullable();
            $table->datetime('deleted_at', 4)->nullable();
            $table->timestamps(4);

            $table->foreign('idusuario')->references('idusuario')->on('usuarios');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('ficha_clientes');
    }
}
