<?php

namespace App\Models\TI;
use App\Models\Usuario;

use App\Models\KeepModel;

class Balanco extends KeepModel {
    protected $fillable = ['idusuario','dt_ini','dt_fim','valor','recorrencia','status','tipo','ccusto','equipe', 'operacao', 'descricao'];
    protected $guarded = ['idbalanco'];
    protected $table = 'balanco_ti';
    protected $primaryKey = 'idbalanco';  
    protected $appends = ['responsavel'];

    public function getResponsavelAttribute(){      
        $dados = Usuario::where(['idusuario'=>$this->idusuario])->first();
        return $dados->nome;
    }
}
