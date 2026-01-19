<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class ChangeSimfreteDocstransporteColumns extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('simfrete_docstransporte', function (Blueprint $table) {
            $table->decimal('base_iss', 14, 2)->nullable()->change();
            $table->decimal('aliq_iss', 14, 2)->nullable()->change();
            $table->decimal('valor_iss', 14, 2)->nullable()->change();
            $table->decimal('base_icms', 14, 2)->nullable()->change();
            $table->decimal('aliq_icms', 14, 2)->nullable()->change();
            $table->decimal('valor_icms', 14, 2)->nullable()->change();
            $table->string('tipo_frete', 3)->nullable()->change();
            $table->date('emissao')->nullable()->change();

            $table->boolean('frete_especial')->default(false);
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('simfrete_docstransporte', function (Blueprint $table) {
            $table->decimal('base_iss', 14, 2)->change();
            $table->decimal('aliq_iss', 14, 2)->change();
            $table->decimal('valor_iss', 14, 2)->change();
            $table->decimal('base_icms', 14, 2)->change();
            $table->decimal('aliq_icms', 14, 2)->change();
            $table->decimal('valor_icms', 14, 2)->change();
            $table->string('tipo_frete', 3)->change();
            $table->date('emissao')->change();

            $table->dropColumn('frete_especial');;
        });
    }
}
