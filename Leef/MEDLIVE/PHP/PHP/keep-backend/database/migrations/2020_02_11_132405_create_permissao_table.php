<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreatePermissaoTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('permissoes', function (Blueprint $table) {
            $table->bigIncrements('idpermissao');
            $table->bigInteger('idpai')->nullable();
            $table->string('chave', 30);
            $table->string('descricao', 50);
            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();

            $table->foreign('idpai')->references('idpermissao')->on('permissoes');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('permissoes');
    }
}
