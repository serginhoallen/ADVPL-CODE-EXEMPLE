<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateSimfreteDocsTransporteTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('simfrete_docstransporte', function (Blueprint $table) {
            $table->bigIncrements('iddoc');
            $table->string('serie', 5);
            $table->string('numero');
            $table->date('emissao');
            $table->decimal('valor', 14, 2);
            $table->string('chave', 44)->nullable();
            $table->decimal('total_calc', 14, 2);
            $table->decimal('total_aprov', 14, 2);
            $table->decimal('base_iss', 14, 2);
            $table->decimal('aliq_iss', 14, 2);
            $table->decimal('valor_iss', 14, 2);
            $table->decimal('base_icms', 14, 2);
            $table->decimal('aliq_icms', 14, 2);
            $table->decimal('valor_icms', 14, 2);
            $table->string('tipo_frete', 3);
            $table->bigInteger('idmodal')->nullable();
            $table->bigInteger('idtransportadora')->nullable();
            $table->bigInteger('idremetente')->nullable();
            $table->bigInteger('iddestinatario')->nullable();
            $table->bigInteger('idconsignatario')->nullable();
            $table->bigInteger('idrecebedor')->nullable();
            $table->bigInteger('idorigem')->nullable();
            $table->bigInteger('iddestino')->nullable();
            $table->string('codigo_imposto')->nullable();
            $table->string('situacao')->nullable();
            $table->datetime('situacao_datahora', 4)->nullable();

            $table->foreign('idmodal')->references('idmodal')->on('simfrete_modais');
            $table->foreign('idtransportadora')->references('idpessoa')->on('simfrete_pessoas');
            $table->foreign('idremetente')->references('idpessoa')->on('simfrete_pessoas');
            $table->foreign('iddestinatario')->references('idpessoa')->on('simfrete_pessoas');
            $table->foreign('idconsignatario')->references('idpessoa')->on('simfrete_pessoas');
            $table->foreign('idrecebedor')->references('idpessoa')->on('simfrete_pessoas');
            $table->foreign('idorigem')->references('idlocalidade')->on('simfrete_localidades');
            $table->foreign('iddestino')->references('idlocalidade')->on('simfrete_localidades');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('simfrete_docstransporte');
    }
}
