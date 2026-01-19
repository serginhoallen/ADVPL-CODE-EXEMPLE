<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateSimfreteNotasfiscaisTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('simfrete_notasfiscais', function (Blueprint $table) {
            $table->bigIncrements('idnota');
            $table->string('serie', 5);
            $table->string('numero', 50);
            $table->datetime('emissao');
            $table->datetime('entrega')->nullable();
            $table->string('chave', 44)->nullable();
            $table->date('prev_entrega')->nullable();
            $table->decimal('valor', 14, 2);
            $table->decimal('peso_bruto', 14, 4);
            $table->decimal('peso_liquido', 14, 4);
            $table->decimal('volume', 14, 4);
            $table->integer('qtd_volumes');
            $table->bigInteger('idorigem');
            $table->bigInteger('iddestino')->nullable();
            $table->bigInteger('idemitente');
            $table->bigInteger('iddestinatario')->nullable();
            $table->decimal('valor_frete_previsto', 14, 2);
            $table->decimal('valor_frete_cobrado', 14, 2);
            $table->decimal('valor_frete_aprovado', 14, 2);

            $table->foreign('idorigem')->references('idlocalidade')->on('simfrete_localidades');
            $table->foreign('iddestino')->references('idlocalidade')->on('simfrete_localidades');
            $table->foreign('idemitente')->references('idpessoa')->on('simfrete_pessoas');
            $table->foreign('iddestinatario')->references('idpessoa')->on('simfrete_pessoas');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('simfrete_notasfiscais');
    }
}
