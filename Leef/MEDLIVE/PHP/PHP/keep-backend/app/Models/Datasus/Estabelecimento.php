<?php

namespace App\Models\Datasus;

use Illuminate\Database\Eloquent\Model;
use DB;

use App\Helpers\BuilderTrait;
use App\Models\Protheus\SA1;
use App\Models\Protheus\SUS;
use App\Models\CRM\NucleoVendedor;

class Estabelecimento extends Model {
    use BuilderTrait;

    protected $fillable = [ 'idestabelecimento','cnes','cnpj_mantedora','tipo_pessoa','nivel_dep','razao_social','fantasia',
                            'logradouro','endereco','complemento','bairro','cep','regiao_saude','microregiao','distrito_sanitario',
                            'distrito_administrativo','telefone','fax','email','cpf','cnpj','atividade','clientela','alvara',
                            'dt_expedicao','orgao_exp','val_licenca_sanitaria','licenca_sanitaria','unidade','turno_atendimento',
                            'estado_gestor','idmunicipio','dt_atualizacao','usuario','cpf_diretor_cln','reg_diretor_cln',
                            'adesao_filantrop','motivo_desab','url','latitude','longitude','dt_atu_geo','usuario_geo','idnatureza',
                            'estab_sempre_aberto','geracredito_gerente_sgif','conexao_internet','tipo_unidade','fantasia_abrev',
                            'gestao','dt_atualizacao_origem','tipo_estabelecimento','atividade_principal','etapa_funil' ];
    protected $table = 'KEEP_MEDLIVE.dbo.datasus_estabelecimentos';
    protected $primaryKey = 'idestabelecimento';
    public $timestamps = false;

    /**
     * Relations
     */
    public function municipio() {
        return $this->belongsTo(Municipio::class, 'idmunicipio', 'idmunicipio');
    }

    public function tipo() {
        return $this->belongsTo(TipoEstabelecimento::class, 'tipo_estabelecimento', 'codigo');
    }

    public function cliente_protheus() {
        return $this->belongsTo(SA1::class, 'cnpj', 'A1_CGC');
    }

    public function leitos() {
        return $this->hasMany(EstabelecimentoComplementar::class, 'idestabelecimento', 'idestabelecimento');
    }

    /**
     * Funções estáticas
     */
    /**
     * Potencial de leitos por Vendedor
     */
    public static function potencial($vendedores) {
        $estados = NucleoVendedor::whereIn('codigo_protheus', $vendedores)->first()->nucleo->estados;
        
        $complementares = DB::table('datasus_estabelecimentos_complementares')
            ->select('idestabelecimento', DB::raw('SUM(qtd_existente) AS quantidade'))
            ->groupBy('idestabelecimento');
        $clientes = DB::table('PROTHEUS11_PRODUCAO.dbo.SA1010')
            ->select('A1_FILIAL', 'A1_COD', 'A1_LOJA', 'A1_CGC', 'A1_VEND')
            ->whereRaw("D_E_L_E_T_ <> '*'")
            ->distinct();

        $sql = DB::connection('intranet')->table('datasus_estabelecimentos AS e')
            ->join('datasus_municipios AS m', 'm.idmunicipio', '=', 'e.idmunicipio')
            ->leftJoinSub($complementares, 'ec', 'ec.idestabelecimento', '=', 'e.idestabelecimento')
            ->leftJoinSub($clientes, 'c', function($join){
                $join->on('c.A1_FILIAL', DB::raw('01'))->on('c.A1_CGC', DB::raw("IIF(e.cnpj = '', e.cnpj_mantedora, e.cnpj)"));
            })
            ->whereIn('m.uf', explode(';', $estados))
            ->select(
                DB::raw('SUM(IIF(A1_COD IS NULL, 1, 0)) AS estab_n_atende'),
                DB::raw('SUM(IIF(A1_COD IS NOT NULL, 1, 0)) AS estab_atende'),
                DB::raw('COUNT(*) AS estab_total'),
                DB::raw('SUM(IIF(A1_COD IS NULL, ec.quantidade, 0)) AS leitos_n_atende'),
                DB::raw('SUM(IIF(A1_COD IS NOT NULL, ec.quantidade, 0)) AS leitos_atende'),
                DB::raw('SUM(ec.quantidade) AS leitos_total')
            );
        return $sql->get();
    }

    public function scopeResumoLeitos($query) {
        $query->groupBy($query->getQuery()->columns);
        $query->join('datasus_estabelecimentos_complementares AS c', 'c.idestabelecimento', 'datasus_estabelecimentos.idestabelecimento');
        $query->selectRaw('SUM(c.qtd_sus) AS leitos_sus');
        $query->selectRaw('SUM(c.qtd_existente) AS leitos_total');
        $query->selectRaw('(SUM(c.qtd_existente) - SUM(c.qtd_sus)) AS leitos_par');
    }

    public function scopeSomenteEstados($query, $filtro) {
        $query->join('datasus_municipios', 'datasus_municipios.idmunicipio', 'datasus_estabelecimentos.idmunicipio');
        $query->whereIn('datasus_municipios.uf', $filtro);
    }

    public function scopeSomenteEspecialidade($query, $filtro) {
        $query->whereHas('leitos.tipoLeito.especialidade', function($t) use ($filtro){
            $t->whereIn('datasus_especialidades.idespecialidade', $filtro);
        });
    }

    public function scopeOrderMunicipio($query, $campo, $direcao = 'asc') {
        if (!$this->isJoined($query, 'datasus_municipios')) {
            $query->join('datasus_municipios', 'datasus_municipios.idmunicipio', 'datasus_estabelecimentos.idmunicipio');
        }
        $query->orderBy('datasus_municipios.' . $campo, $direcao);
        //Adiciona campo de order by ao agrupamento
        if (count($query->getQuery()->groups) > 0) {
            $query->groupBy('datasus_municipios.' . $campo);
        }
    }

    
}


