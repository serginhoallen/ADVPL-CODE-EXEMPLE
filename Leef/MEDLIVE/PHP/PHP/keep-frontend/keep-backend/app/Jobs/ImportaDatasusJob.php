<?php

namespace App\Jobs;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use Exception;
use Log;
use DB;

use App\Models\Datasus;
use App\Models\Protheus\SUS;

class ImportaDatasusJob implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    public $tries = 2;
    public $timeout = 54000;

    private $funcao;
    /**
     * Create a new job instance.
     *
     * @return void
     */
    public function __construct($funcao = 'importar') {
        $this->funcao = $funcao;
    }

    /**
     * Execute the job.
     *
     * @return void
     */
    public function handle() {
        if ($this->funcao == 'importar') {
            $this->municipios();
            $this->naturezas();
            $this->leitos();
            $this->estabelecimentos();
            $this->estabelecimentos_complementares();
            $this->mantenedoras();
        } else if ($this->funcao == 'registrar_protheus') {
            $this->registraSUS();
        }
    }

    private function municipios(){
        $cabecalho = true;
        $file = $file = fopen(storage_path('app/datasus') . '/tbMunicipio202009.csv', "r");
        while (($data = fgetcsv($file, 0, ";")) !== FALSE){
            if (!$cabecalho) {
                Datasus\Municipio::firstOrCreate([ 'idmunicipio' => $data[0] ], [
                    'nome' => $data[1],
                    'uf' => $data[2],
                    'cadastro' => $data[3],
                    'populacao' => $data[10]
                ]);
            } else {
                $cabecalho = !$cabecalho;
            }
        }
        fclose($file);
    }

    private function naturezas(){
        $cabecalho = true;
        $file = $file = fopen(storage_path('app/datasus') . '/tbNaturezaJuridica202009.csv', "r");
        while (($data = fgetcsv($file, 0, ";")) !== FALSE){
            if (!$cabecalho) {
                Datasus\NaturezaJuridica::firstOrCreate([ 'idnatureza' => $data[0] ], [
                    'descricao' => $data[1]
                ]);
            } else {
                $cabecalho = !$cabecalho;
            }
        }
        fclose($file);
    }

    private function leitos(){
        $cabecalho = true;
        $file = $file = fopen(storage_path('app/datasus') . '/tbLeito202009.csv', "r");
        while (($data = fgetcsv($file, 0, ";")) !== FALSE){
            if (!$cabecalho) {
                Datasus\TipoLeito::firstOrCreate([ 'idtipo_leito' => $data[0] ], [
                    'descricao' => $data[1],
                    'tipo' => $data[2]
                ]);
            } else {
                $cabecalho = !$cabecalho;
            }
        }
        fclose($file);
    }

    private function estabelecimentos(){
        $estabelecimentos = collect();
        $cabecalho = true;
        $file = $file = fopen(storage_path('app/datasus') . '/tbEstabelecimento202009.csv', "r");
        while (($data = fgetcsv($file, 0, ";")) !== FALSE){
            if (!$cabecalho) {
                try {
                    $m = Datasus\Municipio::find(intval($data[31]));
                    $n = Datasus\NaturezaJuridica::find(intval($data[43]));
                    Datasus\Estabelecimento::updateOrCreate([ 'idestabelecimento' => $data[0] ], [
                        'cnes' => strval($data[1]),
                        'cnpj_mantedora' => strval($data[2]),
                        'tipo_pessoa' => strval($data[3]),
                        'nivel_dep' => strval($data[4]),
                        'razao_social' => strval($data[5]),
                        'fantasia' => strval($data[6]),
                        'logradouro' => strval($data[7]),
                        'endereco' => strval($data[8]),
                        'complemento' => strval($data[9]),
                        'bairro' => strval($data[10]),
                        'cep' => strval($data[11]),
                        'regiao_saude' => strval($data[12]),
                        'microregiao' => strval($data[13]),
                        'distrito_sanitario' => strval($data[14]),
                        'distrito_administrativo' => strval($data[15]),
                        'telefone' => strval($data[16]),
                        'fax' => strval($data[17]),
                        'email' => strval($data[18]),
                        'cpf' => strval($data[19]),
                        'cnpj' => strval($data[20]),
                        'atividade' => strval($data[21]),
                        'clientela' => strval($data[22]),
                        'alvara' => strval($data[23]),
                        'dt_expedicao' => date('Ymd', strtotime($data[24])),
                        'orgao_exp' => strval($data[25]),
                        'val_licenca_sanitaria' => date('Ymd', strtotime($data[26])),
                        'licenca_sanitaria' => strval($data[27]),
                        'unidade' => strval($data[28]),
                        'turno_atendimento' => strval($data[29]),
                        'estado_gestor' => strval($data[30]),
                        'idmunicipio' => $m ? $m->idmunicipio : null,
                        'dt_atualizacao' => strval($data[32]),
                        'usuario' => strval($data[33]),
                        'cpf_diretor_cln' => strval($data[34]),
                        'reg_diretor_cln' => strval($data[35]),
                        'adesao_filantrop' => strval($data[36]),
                        'motivo_desab' => strval($data[37]),
                        'url' => strval($data[38]),
                        'latitude' => strval($data[39]),
                        'longitude' => strval($data[40]),
                        'dt_atu_geo' => strval($data[41]),
                        'usuario_geo' => strval($data[42]),
                        'idnatureza' => $n ? $n->idnatureza : null,
                        'estab_sempre_aberto' => strval($data[44]),
                        'geracredito_gerente_sgif' => strval($data[45]),
                        'conexao_internet' => strval($data[46]),
                        'tipo_unidade' => strval($data[47]),
                        'fantasia_abrev' => strval($data[48]),
                        'gestao' => strval($data[49]),
                        'dt_atualizacao_origem' => strval($data[50]),
                        'tipo_estabelecimento' => strval($data[51]),
                        'atividade_principal' => strval($data[51])
                    ]); 
                } catch (Exception $ex) {
                    Log::error($ex->getMessage());
                    Log::error(json_encode($data));
                }
                
            } else {
                $cabecalho = !$cabecalho;
            }
        }
        fclose($file);
    }

    private function estabelecimentos_complementares(){
        $cabecalho = true;
        $file = $file = fopen(storage_path('app/datasus') . '/rlEstabComplementar202009.csv', "r");
        while (($data = fgetcsv($file, 0, ";")) !== FALSE){
            if (!$cabecalho) {
                try {
                    if ($estab = Datasus\Estabelecimento::find($data[0])) {
                        Datasus\EstabelecimentoComplementar::updateOrCreate([ 
                            'idestabelecimento' => $estab->idestabelecimento,
                            'idtipo_leito' => $data[1]
                         ], [
                            'alt_comp' => $data[3],
                            'qtd_existente' => $data[4],
                            'qtd_contratada' => $data[5],
                            'qtd_sus' => $data[6]
                        ]);
                    }
                } catch (Exception $ex) {
                    Log::error($ex->getMessage());
                    Log::error(json_encode($data));
                }
            } else {
                $cabecalho = !$cabecalho;
            }
        }
        fclose($file);
    }

    private function registraSUS() {
        $tableSUS = config('database.connections.protheus.database');
        $estabelecimentos = Datasus\Estabelecimento::where('motivo_desab', '')
            ->leftJoin("{$tableSUS}.dbo.SUS010", "US_IDKEEP", "idestabelecimento")
            ->whereNull('US_IDKEEP');
        foreach($estabelecimentos->cursor() as $estab) {
            if ($estab->cnpj && $sus = SUS::where('US_CGC', $estab->cnpj)->first()) {
                $sus->update(['US_IDKEEP' => $estab->idestabelecimento]);
            } else {
                SUS::create([
                    'US_COD' => SUS::proxCod(),
                    'US_LOJA' => '01',
                    'US_NOME' => $estab->razao_social,
                    'US_NREDUZ' => $estab->fantasia,
                    'US_TIPO' => 'F',
                    'US_END' => "{$estab->logradouro} {$estab->endereco}",
                    'US_MUN' => @$estab->municipio->nome,
                    'US_BAIRRO' => $estab->bairro,
                    'US_CEP' => $estab->cep,
                    'US_EST' => @$estab->municipio->uf,
                    'US_TEL' => $estab->telefone,
                    'US_EMAIL' => substr($estab->email, 0, 50),
                    'US_CGC' => $estab->cnpj,
                    'US_CGCMAN' => $estab->cnpj_mantedora,
                    'US_SATIV2' => @$estab->tipo->codseg_protheus ?? '',
                    'US_ORIGEM' => 'D',
                    'US_PAIS' => '105',
                    'US_MIDIA' => '000006',
                    'US_PESSOA' => 'J',
                    'US_DTCAD' => date('Ymd'),
                    'US_HRCAD' => date('H:i'),
                    'US_MSBLQL' => '2',
                    'US_IDKEEP' => $estab->idestabelecimento
                ]);
            }
        }

        $mantenedoras = Datasus\Mantenedora::leftJoin("{$tableSUS}.dbo.SUS010", function($join){
            $join->on("US_CGCMAN", "cnpj");
            $join->on("D_E_L_E_T_", '<>', DB::raw("'*'"));
        });
        foreach ($mantenedoras->cursor() as $mantenedora) {
            SUS::updateOrCreate(['US_CGCMAN' => str_pad($mantenedora->cnpj, 14, '0', STR_PAD_LEFT)], [
                'US_COD' => SUS::proxCod(),
                'US_LOJA' => '01',
                'US_NOME' => $mantenedora->razao_social,
                'US_NREDUZ' => $mantenedora->razao_social,
                'US_TIPO' => 'F',
                'US_END' => $mantenedora->logradouro,
                'US_MUN' => @$mantenedora->municipio->nome,
                'US_BAIRRO' => $mantenedora->bairro,
                'US_CEP' => $mantenedora->cep,
                'US_EST' => @$mantenedora->municipio->uf,
                'US_TEL' => $mantenedora->telefone,
                'US_EMAIL' => substr($mantenedora->email, 0, 50),
                'US_CGC' => str_pad($mantenedora->cnpj, 14, '0', STR_PAD_LEFT),
                'US_SATIV' => '000001',
                'US_ORIGEM' => 'D',
                'US_PAIS' => '105',
                'US_MIDIA' => '000006',
                'US_PESSOA' => 'J',
                'US_DTCAD' => date('Ymd'),
                'US_HRCAD' => date('H:i'),
                'US_MSBLQL' => '2',
                'US_IDKEEP' => 'MANTENEDORA'
            ]);
        }
    }

    private function mantenedoras(){
        $cabecalho = true;
        $file = $file = fopen(storage_path('app/datasus') . '/tbMantenedora202009.csv', "r");
        while (($data = fgetcsv($file, 0, ";")) !== FALSE){
            if (!$cabecalho) {
                try {
                    $m = Datasus\Municipio::find(intval($data[10]));
                    $n = Datasus\NaturezaJuridica::find(intval($data[16]));
                    Datasus\Mantenedora::updateOrCreate([ 'cnpj' => $data[0] ], [
                        'razao_social' => $data[4],
                        'logradouro' => $data[5] . ' ' . $data[6],
                        'bairro' => $data[8],
                        'cep' => $data[9],
                        'telefone' => $data[12],
                        'idmunicipio' => $m ? $m->idmunicipio : null,
                        'idnatureza' => $n ? $n->idnatureza : null,
                        'data_atualizacao' => $data[17]
                    ]); 
                } catch (Exception $ex) {
                    Log::error($ex->getMessage());
                    Log::error(json_encode($data));
                }
                
            } else {
                $cabecalho = !$cabecalho;
            }
        }
        fclose($file);
    }
}