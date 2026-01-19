<?php

namespace App\Models\TI;

use App\Models\KeepModel;

class Acesso extends KeepModel {
    protected $fillable = ['idusuario', 'ip_rede','ip_wifi','vpn'];
    protected $guarded = ['idacesso'];
    protected $table = 'ti_acessos';
    protected $primaryKey = 'idacesso';
            
}
