<?php

namespace App\Models\IA;

use Illuminate\Database\Eloquent\Model;

use App\Models\Protheus\SA1;

class Cliente extends Model {
    protected $fillable = [ 'codigo','nome','loja','telefone','contato' ];
    protected $guarded = ['idcliente'];
    protected $table = 'ia_clientes';
    protected $primaryKey = 'idcliente';
    public $timestamps = false;

    public function clienteProtheus() {
        return $this->belongsTo(SA1::class, 'codigo', 'A1_COD');
    }
}


