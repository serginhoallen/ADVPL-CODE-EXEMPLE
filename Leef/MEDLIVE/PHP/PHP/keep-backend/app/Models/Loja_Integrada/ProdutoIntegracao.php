<?php

namespace App\Models\Loja_Integrada;

use Illuminate\Database\Eloquent\Model;

class ProdutoIntegracao extends Model {
    protected $fillable = [ 'idproduto','datahora','descricao','body','sucesso','mensagem' ];
    protected $guarded = ['id'];
    protected $table = 'lojaintegrada_integracoes';
    protected $primaryKey = 'id';
    public $timestamps = false;
}


