<?php

namespace App\Models;

use App\Models\Protheus\SA1;
use App\Models\Protheus\SUS;

class UsuarioAgendamento extends KeepModel {
    protected $fillable = [ 'idusuario','inicio','fim','timed','cor','assunto','descricao','tipo_agendamento','recno_sa1','recno_sus','meio_comunicacao','nome','cargo','setor','conclusao','prox_visita',
                            'finalizado', 'especialidade' , 'fornecedor', 'segmento'];
    protected $guarded = ['idagendamento'];
    protected $table = 'usuarios_agendamentos';
    protected $primaryKey = 'idagendamento';
    protected $casts = [
        'inicio' => 'datetime:Y-m-d H:i:s',
        'fim' => 'datetime:Y-m-d H:i:s'
    ];

    public function usuario() {
        return $this->belongsTo(Usuario::class, 'idusuario', 'idusuario');
    }

    public function cliente() {
        return $this->belongsTo(SA1::class, 'recno_sa1', 'R_E_C_N_O_');
    }

    public function prospect() {
        return $this->belongsTo(SUS::class, 'recno_sus', 'R_E_C_N_O_');
    }
}


