<?php

namespace App\Models\IA\Recorrencia;

use Illuminate\Database\Eloquent\Model;

class Email extends Model {
    protected $fillable = [ 'idcliente','idproduto','envio' ];
    protected $guarded = ['idemail'];
    protected $table = 'ia_recorrencias_emails';
    protected $primaryKey = 'idemail';
    public $timestamps = false;
}