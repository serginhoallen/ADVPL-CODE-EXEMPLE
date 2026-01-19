<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreatePermissoesUsuariosTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('permissoes_usuarios', function (Blueprint $table) {
            $table->bigIncrements('idpermissao_usuario');
            $table->bigInteger('idpermissao');
            $table->bigInteger('idusuario');
            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();

            $table->foreign('idpermissao')->references('idpermissao')->on('permissoes');
            $table->foreign('idusuario')->references('idusuario')->on('usuarios');

            $table->unique(['idpermissao','idusuario','deleted_at']);
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('permissoes_usuarios');
    }
}
