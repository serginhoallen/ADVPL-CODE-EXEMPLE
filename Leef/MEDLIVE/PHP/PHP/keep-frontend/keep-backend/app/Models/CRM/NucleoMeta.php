<?php

namespace App\Models\CRM;

use App\Models\KeepModel;

class NucleoMeta extends KeepModel {
    protected $fillable = ['periodo','meta','idnucleo'];
    protected $guarded = ['idnucleo_meta'];
    protected $table = 'crm_nucleos_metas';
    protected $primaryKey = 'idnucleo_meta';

    public function nucleo() {
        return $this->belongsTo(CRMNucleo::class, 'idnucleo', 'idnucleo');
    }
}
