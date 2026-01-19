<?php

namespace App\Models\SimFrete;

use Illuminate\Database\Eloquent\Model;

class NotaFiscal extends Model {
    protected $fillable = [ 'serie','numero','emissao','entrega','chave','prev_entrega','valor','peso_bruto','peso_liquido','volume','qtd_volumes',
                            'idorigem','iddestino','idemitente','iddestinatario','valor_frete_previsto','valor_frete_cobrado','valor_frete_aprovado' ];
    protected $guarded = ['idnota'];
    protected $table = 'simfrete_notasfiscais';
    protected $primaryKey = 'idnota';
    public $timestamps = false;

    public function ocorrencias(){
        return $this->hasMany(Ocorrencia::class, 'idnota', 'idnota');
    }
}


