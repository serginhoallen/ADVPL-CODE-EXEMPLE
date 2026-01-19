<?php

namespace App\Models;

use App\Models\Protheus\SUS;

class ProspeccaoInteracao extends KeepModel {
    protected $fillable = [ 'datahora','interacao','idprospect','idestab_datasus','idusuario', 'usuario','tipo','origem','forma_interacao','etapa_funil','contato_cargo','contato_nome','contato_email','contato_telefone','melhores_dias','melhores_horarios' ];
    protected $guarded = ['idinteracao'];
    protected $table = 'prospeccao_interacoes';
    protected $primaryKey = 'idinteracao';

    public function prospectProtheus() {
        return SUS::find($this->idprospect);
    }

    public function usuario() {
        return $this->belongsTo(Usuario::class, 'idusuario', 'idusuario');
    }
}



