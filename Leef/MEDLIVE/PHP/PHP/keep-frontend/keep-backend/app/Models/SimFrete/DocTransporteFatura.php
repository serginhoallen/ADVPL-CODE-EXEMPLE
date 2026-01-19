<?php

namespace App\Models\SimFrete;

use Illuminate\Database\Eloquent\Model;

class DocTransporteFatura extends Model {
    protected $fillable = [ 'iddoc', 'idfatura'];
    protected $guarded = ['id'];
    protected $table = 'simfrete_docstransporte_faturas';
    protected $primaryKey = 'id';
    public $timestamps = false;
}
