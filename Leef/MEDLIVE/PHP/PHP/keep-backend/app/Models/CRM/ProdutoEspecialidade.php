<?php

namespace App\Models\CRM;

use App\Models\KeepModel;
use App\Models\Protheus;

use DB;

class ProdutoEspecialidade extends KeepModel {
    protected $fillable = ['codigo_protheus','idespecialidade','observacoes'];
    protected $guarded = ['idproduto_especialidade'];
    protected $table = 'crm_produto_especialidades';
    protected $primaryKey = 'idproduto_especialidade';
    protected $appends = [ 'descricao' ];

    public function getDescricaoAttribute() {
        if (isset($this->codigo_protheus)) {
            $produto = Protheus\SB1::where('B1_COD', $this->codigo_protheus)->first();
            return @$produto->B1_DESC ?? null;
        }
        return null;
    }

    /**
     * Relations
     */
    public function especialidade() {
        return $this->belongsTo(Especialidade::class, 'idespecialidade', 'idespecialidade');
    }

    public function scopeFiltrarEstabelecimento($query, $filtro) {
        $query->selectRaw('RTRIM(B1_COD) as codigo, RTRIM(B1_DESC) as produto, B1_TIPO as grupo');
        $query->selectRaw('SUM(dec.qtd_sus ) as qtd_sus, SUM(dec.qtd_existente) as qtd_total, SUM(dec.qtd_existente) - SUM(dec.qtd_sus ) as qtd_par');
        $query->join('PROTHEUS11_PRODUCAO.dbo.SB1010', function($join){
            $join->on('B1_FILIAL', DB::raw("'0101'"));
            $join->on('B1_COD', 'crm_produto_especialidades.codigo_protheus');
            $join->on('D_E_L_E_T_', '<>', DB::raw("'*'"));
        });
        $query->join('datasus_tipoleitos_especialidades as dte', 'dte.idespecialidade', 'crm_produto_especialidades.idespecialidade');
        $query->join('datasus_estabelecimentos_complementares as dec', 'dec.idtipo_leito', 'dte.idtipo_leito');
        $query->whereIn('dec.idestabelecimento', $filtro);
        $query->groupBy('B1_COD', 'B1_DESC', 'B1_TIPO');
    }

    public function scopeFiltrarClasses($query, $filtro) {
        $query->whereExists(function($query) use($filtro) {
            $query->from('PROTHEUS11_PRODUCAO.dbo.SB1010')
                ->whereIn('B1_GRUgPO', $filtro)
                ->where('B1_COD', 'crm_produto_especialidades.codigo_protheus');
        });
    }
}




