<?php

namespace App\Models;

class AgendamentoNfFabricante extends KeepModel {
    protected $fillable = [ 'codigo','loja', 'produtos', 'descricao', 'recorrencia', 'destinatario', 'copia' ];
    protected $guarded = ['idagendamento'];
    protected $table = 'agendamentos_nfs_fabricante';
    protected $primaryKey = 'idagendamento';
}