<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateLicitacaoProdutosTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('licitacao_produtos', function (Blueprint $table) {
            $table->id();
            $table->string('codigo', 50)->nullable();
            $table->string('cod_licitasys', 30);
            $table->bigInteger('recno_sb1')->nullable();
            $table->string('descricao', 500)->nullable();
            $table->bigInteger('idtabela_icm')->nullable();
            $table->string('tabela', 20)->nullable();
            $table->decimal('compra', 18, 2)->nullable();
            $table->bigInteger('recno_sa2')->nullable();
            $table->string('fornecedor', 255)->nullable();
            $table->string('grupo', 100)->nullable();
            $table->decimal('icms_compra', 18, 2)->nullable();
            $table->decimal('mc', 18, 2)->nullable();
            $table->string('registro', 50)->nullable();
            $table->datetime('deleted_at', 4)->nullable();
            $table->timestamps(4);

            $table->foreign('idtabela_icm')->references('id')->on('licitacao_tabelas_icm');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('licitacao_produtos');
    }
}
