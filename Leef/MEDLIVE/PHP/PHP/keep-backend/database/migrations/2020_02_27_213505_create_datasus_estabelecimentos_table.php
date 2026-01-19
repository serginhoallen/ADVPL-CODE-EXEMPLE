<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateDatasusEstabelecimentosTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('datasus_estabelecimentos', function (Blueprint $table) {
            $table->string('idestabelecimento');
            $table->string('cnes');
            $table->string('cnpj_mantedora', 14);
            $table->string('tipo_pessoa');
            $table->string('nivel_dep');
            $table->string('razao_social');
            $table->string('fantasia');
            $table->string('logradouro');
            $table->string('endereco');
            $table->string('complemento');
            $table->string('bairro');
            $table->string('cep', 8);
            $table->string('regiao_saude');
            $table->string('microregiao');
            $table->string('distrito_sanitario');
            $table->string('distrito_administrativo');
            $table->string('telefone');
            $table->string('fax');
            $table->string('email');
            $table->string('cpf', 11);
            $table->string('cnpj', 14);
            $table->string('atividade');
            $table->string('clientela');
            $table->string('alvara');
            $table->datetime('dt_expedicao');
            $table->string('orgao_exp');
            $table->datetime('val_licenca_sanitaria');
            $table->string('licenca_sanitaria');
            $table->string('unidade');
            $table->string('turno_atendimento');
            $table->string('estado_gestor');
            $table->integer('idmunicipio');
            $table->string('dt_atualizacao', 10);
            $table->string('usuario');
            $table->string('cpf_diretor_cln', 14);
            $table->string('reg_diretor_cln');
            $table->string('adesao_filantrop');
            $table->string('motivo_desab');
            $table->string('url');
            $table->string('latitude');
            $table->string('longitude');
            $table->string('dt_atu_geo', 10);
            $table->string('usuario_geo');
            $table->bigInteger('idnatureza');
            $table->string('estab_sempre_aberto');
            $table->string('geracredito_gerente_sgif');
            $table->string('conexao_internet', 1)->default('N');
            $table->string('tipo_unidade');
            $table->string('fantasia_abrev');
            $table->string('gestao', 1);
            $table->string('dt_atualizacao_origem', 10);
            $table->string('tipo_estabelecimento');
            $table->string('atividade_principal');

            $table->primary('idestabelecimento');
            $table->foreign('idnatureza')->references('idnatureza')->on('datasus_naturezas_juridicas');
            $table->foreign('idmunicipio')->references('idmunicipio')->on('datasus_municipios');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('datasus_estabelecimentos');
    }
}
