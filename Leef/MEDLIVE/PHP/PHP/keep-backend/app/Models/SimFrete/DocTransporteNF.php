<?php

namespace App\Models\SimFrete;

use Illuminate\Database\Eloquent\Model;

class DocTransporteNF extends Model {
    protected $fillable = [ 'iddoc', 'idnota'];
    protected $guarded = ['id'];
    protected $table = 'simfrete_docstransporte_nfs';
    protected $primaryKey = 'id';
    public $timestamps = false;
}
