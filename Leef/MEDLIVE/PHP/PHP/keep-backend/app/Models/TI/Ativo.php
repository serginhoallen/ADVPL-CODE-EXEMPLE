<?php

namespace App\Models\TI;

use App\Models\KeepModel;

class Ativo extends KeepModel {
    protected $fillable = ['patrimonio','tipo','marca','modelo','sisop','oem','ram','processador','placa_adicional','hd','ssd','office','usuario','colaborador','aquisicao','localizacao','situacao'];
    protected $guarded = ['idativo'];
    protected $table = 'ti_ativos';
    protected $primaryKey = 'idativo';        
}
