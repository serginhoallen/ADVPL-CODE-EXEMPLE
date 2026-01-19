<?php

namespace App\Models\SAC;

use App\Models\KeepModel;

use App\Models\Protheus\SB1;

class ItemChamadoSac extends KeepModel {
    protected $fillable = [ 'cod_produto','quantidade','vlr_unit','vlr_total','recno_sb1','idsac' ];
    protected $guarded = ['id'];
    protected $table = 'sac_chamados_itens';
    protected $primaryKey = 'id';    

    public function chamado() {
        return $this->belongsTo(ChamadoSac::class, 'idsac');
    }

    public function produto() {
        return $this->belongsTo(SB1::class, 'recno_sb1');
    }
}


