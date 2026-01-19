<?php

namespace App\Models\Datasus;

use Illuminate\Database\Eloquent\Model;

class TipoEstabelecimento extends Model {
    protected $fillable = [ 'codigo','descricao','codseg_protheus' ];
    protected $table = 'datasus_tiposestabelecimento';
    protected $primaryKey = 'codigo';
    public $timestamps = false;
}

