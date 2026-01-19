<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateProdutoEspecialidadesTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('crm_produto_especialidades', function (Blueprint $table) {
            $table->bigIncrements('idproduto_especialidade');
            $table->string('codigo_protheus');
            $table->bigInteger('idespecialidade');
            $table->string('observacoes');
            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();

            $table->foreign('idespecialidade')->references('idespecialidade')->on('datasus_especialidades');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('crm_produto_especialidades');
    }
}
