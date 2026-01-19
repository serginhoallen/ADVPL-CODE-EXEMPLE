<?php

namespace App\Models;
use App\Models\Protheus\CT1;

class Orcamento extends KeepModel {
    protected $fillable = [ 'idcontacontabil','finalizada', 'ano','orc_jan','cus_jan','orc_fev','cus_fev','orc_mar','cus_mar','orc_abr','cus_abr',
    'orc_mai','cus_mai','orc_jun','cus_jun','orc_jul','cus_jul','orc_ago','cus_ago','orc_set','cus_set','orc_out','cus_out','orc_nov','cus_nov','orc_dez', 'cus_dez'];
    protected $guarded = ['idorcamento'];
    protected $table = 'gestao_orcamentaria';
    protected $primaryKey = 'idorcamento';

    public function scopeSomenteAutorizados($query, $responsaveis){
        if (!$responsaveis) {
            $usuario = [auth()->user()->idusuario];
        } else {
            $usuario = $responsaveis;
        }
        $contas = OrcamentoResponsavel::whereIn('idusuario', $usuario)->get('idccontabil');
        $query->whereIn("idcontacontabil", explode(',', $contas->implode('idccontabil', ',')));
    }

    public function scopeContaContabil($query){
       $query->join("PROTHEUS11_PRODUCAO.dbo.CT1010 as ct1", "ct1.CT1_CONTA", "gestao_orcamentaria.idcontacontabil");
       $query->where('CT1_ORCA', 'S');
       $query->selectRaw("RTRIM(ct1.CT1_DESC01) as descricao");
       $query->addSelect("gestao_orcamentaria.*");
    }

}


