<?php

namespace App\Models;

use App\Models\Protheus\SED;
use App\Models\Protheus\CTT;
use App\Models\Protheus\SA2;


class Despesas extends KeepModel {
    protected $fillable = ['iddespesa','idusuario','descricao','ccusto','natureza', 'fornecedor','vencimento','valor', 'nronota', 'status', 'rateio'];
    protected $guarded = ['iddespesa'];
    protected $table = 'despesas';
    protected $primaryKey = 'iddespesa';
    protected $appends = ['DescNatureza', 'DescCCusto', 'Solicitante', 'FornecDesc'];

    public function getDescNaturezaAttribute(){
        if ($this->natureza != null ){
            if ($dados = SED::where(['ED_CODIGO'=>$this->natureza])->first())
                return $this->natureza.' - '.$dados->ED_DESCRIC;
        } else
            return '';
    }

    public function getDescCCustoAttribute(){
        if ($this->ccusto != null ){
            if ($dados = CTT::where(['CTT_CUSTO'=>$this->ccusto])->first())
                return $this->ccusto.' - '.$dados->CTT_DESC01;
        } else
            return '';
    }

    public function getSolicitanteAttribute(){
        $dados = Usuario::where(['idusuario'=>$this->idusuario])->first();
        return $dados->nome;
    }

    public function getFornecDescAttribute(){
        if ($this->fornecedor != null ){
            if ($dados = SA2::where(['A2_CGC'=>$this->fornecedor])->first())
                return $this->fornecedor.' - '.$dados->A2_NOME.'('.$dados->A2_LOJA.')';
        } else
            return '';
    }

    public function usuario() {
        return $this->belongsTo(Usuario::class, 'idusuario', 'idusuario');
    }

    public function anexos() {
        return $this->hasMany(DespesasAnexos::class, 'iddespesa', 'iddespesa');
    }

    public function aprovadores() {
        return $this->hasMany(DespesasAprovadores::class, 'iddespesa', 'iddespesa');
    }

}
