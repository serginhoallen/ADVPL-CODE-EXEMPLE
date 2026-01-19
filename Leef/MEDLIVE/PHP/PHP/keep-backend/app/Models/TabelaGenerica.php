<?php

namespace App\Models;

class TabelaGenerica extends KeepModel {
    protected $fillable = [ 'tabela','chave','valor','descricao','cabecalho','idrelacionado' ];
    protected $table = 'tabelas_genericas';

    public function relacionados() {
        return $this->hasMany(TabelaGenerica::class, 'idrelacionado');
    }

    public function filhos() {
        return $this->hasManyThrough(TabelaGenerica::class, TabelaGenericaRel::class, 'idorigem', 'id', 'id', 'iddestino');
    }

    public static function boot() {
        parent::boot();

        self::creating(function(&$model){
            $ult = TabelaGenerica::where('tabela', $model->tabela)->withTrashed()->max('chave');
            $ult = $ult ? ++$ult : '0000A';
            $model->attributes['chave'] = $ult;
        });

        self::deleting(function(&$model) { 
            $model->relacionados()->delete();
       });
    }
}