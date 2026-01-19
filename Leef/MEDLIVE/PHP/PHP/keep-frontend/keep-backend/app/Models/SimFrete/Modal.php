<?php

namespace App\Models\SimFrete;

use Illuminate\Database\Eloquent\Model;

class Modal extends Model {
    protected $fillable = [ 'descricao' ];
    protected $guarded = ['idmodal'];
    protected $table = 'simfrete_modais';
    protected $primaryKey = 'idmodal';
    public $timestamps = false;
}
