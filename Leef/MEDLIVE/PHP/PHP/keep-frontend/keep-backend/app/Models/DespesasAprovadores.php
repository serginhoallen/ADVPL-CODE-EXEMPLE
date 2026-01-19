<?php

namespace App\Models;
use App\Models\Usuario;

class DespesasAprovadores extends KeepModel {
    protected $fillable = [ 'idusuario','status','iddespesa', 'observacao' ];
    protected $guarded = ['id'];
    protected $table = 'despesas_aprovadores';
    protected $primaryKey = 'id';
    protected $appends = ['nome'];

    public function getNomeAttribute(){
        $dados = Usuario::where(['idusuario'=>$this->idusuario])->first();
        return $dados->nome;
    }

    public function aprovadores() {
        return $this->belongsTo(Despesas::class, 'iddespesa', 'iddespesa');
    }
}
