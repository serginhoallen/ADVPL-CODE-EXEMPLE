<?php

namespace App\Models;

class Ramal extends KeepModel {
    protected $fillable = [ 'idramal','setor','nome','ramal' ];
    protected $guarded = ['idramal'];
    protected $table = 'ramais';
    protected $primaryKey = 'idramal';
}





