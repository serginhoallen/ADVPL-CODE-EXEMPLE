<?php

namespace App\Models\IA;

use Illuminate\Database\Eloquent\Model;

class Produto extends Model {
    protected $fillable = [ 'codigo','descricao','classe','idfabricante','unidade','filial' ];
    protected $guarded = ['idproduto'];
    protected $table = 'ia_produtos';
    protected $primaryKey = 'idproduto';
    public $timestamps = false;

    public function fabricante() {
        return $this->hasOne(Fabricante::class, 'idfabricante', 'idfabricante');
    }
}


