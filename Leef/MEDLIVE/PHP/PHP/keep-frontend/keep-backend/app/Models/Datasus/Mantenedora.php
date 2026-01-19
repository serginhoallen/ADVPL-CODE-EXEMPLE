<?php

namespace App\Models\Datasus;

use Illuminate\Database\Eloquent\Model;

class Mantenedora extends Model {
    protected $fillable = [ 'cnpj','razao_social','logradouro','bairro','cep','telefone','idmunicipio','idnatureza','data_atualizacao' ];
    protected $table = 'datasus_mantenedoras';
    protected $primaryKey = 'cnpj';
    public $timestamps = false;

    public function municipio() {
        return $this->belongsTo(Municipio::class, 'idmunicipio', 'idmunicipio');
    }
}