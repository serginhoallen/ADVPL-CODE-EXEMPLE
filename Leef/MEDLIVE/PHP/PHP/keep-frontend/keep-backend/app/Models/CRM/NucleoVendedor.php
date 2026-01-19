<?php

namespace App\Models\CRM;

use App\Models\KeepModel;
use App\Models\Protheus;

class NucleoVendedor extends KeepModel {
    protected $fillable = ['codigo_protheus','idnucleo'];
    protected $guarded = ['idnucleo_vendedor'];
    protected $table = 'crm_nucleos_vendedores';
    protected $primaryKey = 'idnucleo_vendedor';
    protected $appends = [ 'nome' ];

    //Relations
    public function nucleo() {
        return $this->belongsTo(Nucleo::class, 'idnucleo', 'idnucleo');
    }

    public function vendedor() {
        return $this->belongsTo(Protheus\SA3::class, 'codigo_protheus', 'A3_COD');
    }

    //Acessors
    public function getNomeAttribute() {
        if (isset($this->codigo_protheus)) {
            $vendedor = $this->replicate()->vendedor;
            return @$vendedor->A3_NOME ?? null;
        }
        return null;
    }
}
