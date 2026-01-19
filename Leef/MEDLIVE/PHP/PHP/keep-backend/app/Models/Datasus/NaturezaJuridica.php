<?php

namespace App\Models\Datasus;

use Illuminate\Database\Eloquent\Model;

class NaturezaJuridica extends Model {
    protected $fillable = [ 'idnatureza','descricao' ];
    protected $table = 'datasus_naturezas_juridicas';
    protected $primaryKey = 'idnatureza';
    public $timestamps = false;
}