<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateRomaneiosTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('romaneios', function (Blueprint $table) {
            $table->id();
            $table->string('carga');
            $table->string('descricao')->nullable();
            $table->string('transportadora');
            $table->bigInteger('recno_sa4');
            $table->string('motorista')->nullable();
            $table->bigInteger('recno_da4')->nullable();
            $table->string('veiculo')->nullable();
            $table->bigInteger('recno_da3')->nullable();
            $table->datetime('montado', 4)->nullable();
            $table->timestamps(4);
            $table->datetime('deleted_at', 4)->nullable();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('romaneios');
    }
}
