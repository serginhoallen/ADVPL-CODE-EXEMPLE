<?php

namespace App\Models;

class DespesasAnexos extends KeepModel {
    protected $fillable = [ 'descricao','path','iddespesa' ];
    protected $guarded = ['id'];
    protected $table = 'despesas_anexos';
    protected $primaryKey = 'id';

    public function anexos() {
        return $this->belongsTo(Despesas::class, 'iddespesa', 'iddespesa');
    }
}
