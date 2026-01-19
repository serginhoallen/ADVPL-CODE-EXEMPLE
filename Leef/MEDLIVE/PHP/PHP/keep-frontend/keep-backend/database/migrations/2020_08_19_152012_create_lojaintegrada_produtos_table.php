<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateLojaintegradaProdutosTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('lojaintegrada_produtos', function (Blueprint $table) {
            $table->id();
            $table->bigInteger('id_loja');
            $table->string('nome', 500);
            $table->string('gtin', 50);
            $table->string('sku', 50);
            $table->boolean('ativo');
            $table->boolean('bloqueado');
            $table->boolean('removido');
            $table->decimal('largura', 14, 2)->nullable();
            $table->decimal('altura', 14, 2)->nullable();
            $table->decimal('profundidade', 14, 2)->nullable();
            $table->decimal('peso', 18, 4)->nullable();
            $table->decimal('preco_cheio', 18, 4)->nullable();
            $table->decimal('preco_promo', 18, 4)->nullable();
            $table->integer('quantidade')->nullable();
            $table->integer('quantidade_disponivel')->nullable();
            $table->integer('quantidade_reservada')->nullable();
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
        Schema::dropIfExists('lojaintegrada_produtos');
    }
}
