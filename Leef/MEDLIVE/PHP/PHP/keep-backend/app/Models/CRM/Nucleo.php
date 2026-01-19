<?php

namespace App\Models\CRM;

use App\Models\KeepModel;

class Nucleo extends KeepModel {
    protected $fillable = ['descricao','nome', 'estados'];
    protected $guarded = ['idnucleo'];
    protected $table = 'crm_nucleos';
    protected $primaryKey = 'idnucleo';
}
