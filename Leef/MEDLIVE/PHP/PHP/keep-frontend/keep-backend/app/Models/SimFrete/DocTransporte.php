<?php

namespace App\Models\SimFrete;

use Illuminate\Database\Eloquent\Model;

class DocTransporte extends Model {
    protected $fillable = [ 'serie','numero','emissao','valor','chave','total_calc','total_aprov','base_iss','aliq_iss','valor_iss','base_icms','aliq_icms',
                            'valor_icms','tipo_frete','idmodal','idtransportadora','idremetente','iddestinatario','idconsignatario','idrecebedor',
                            'idorigem','iddestino','codigo_imposto','situacao','situacao_datahora','cfop'];
    protected $guarded = ['iddoc'];
    protected $table = 'simfrete_docstransporte';
    protected $primaryKey = 'iddoc';
    public $timestamps = false;

    public function faturas() {
        return $this->hasManyThrough(Fatura::class, DocTransporteFatura::class, 'iddoc', 'id', 'idfatura', 'iddoc');
    }

    public function transportadora() {
        return $this->belongsTo(Pessoa::class, 'idtransportadora');
    }
}


