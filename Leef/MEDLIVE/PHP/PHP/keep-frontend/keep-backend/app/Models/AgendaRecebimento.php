<?php

namespace App\Models;

class AgendaRecebimento extends KeepModel {
    protected $fillable = ['recno_sf1','data_prevista','observacoes','status_code','status','transportadora'];
    protected $guarded = ['idagendamento'];
    protected $table = 'agenda_recebimentos';
    protected $primaryKey = 'idagendamento';
    protected $filtros = [ 'notafiscal.fornecedor.A2_NOME', 'notafiscal.F1_DOC', 'notafiscal.F1_EMISSAO', 'notafiscal.F1_DTDIGIT' ];

    public function tracker() {
        return $this->hasMany(AgendaRecebimentoTracker::class, 'idagendamento', 'idagendamento');
    }

    public function notafiscal() {
        return $this->belongsTo(Protheus\SF1::class, 'recno_sf1', 'R_E_C_N_O_');
    }
}




