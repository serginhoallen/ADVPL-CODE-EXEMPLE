<?php

namespace App\Models\Protheus;

use Illuminate\Database\Eloquent\Model;

class FBParametroMeta extends Model {
    protected $fillable = [ 'Ano','Mes','Segmento','VlrMetaMes','NumDias','PerMCMes' ];
    protected $table = 'fb_parametro_meta';
    protected $connection = 'protheus';
    protected $primaryKey = 'Id';
    public $timestamps = false;
}
