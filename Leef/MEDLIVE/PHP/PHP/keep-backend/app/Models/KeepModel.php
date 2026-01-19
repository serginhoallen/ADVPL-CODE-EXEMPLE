<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;

class KeepModel extends Model {
    use SoftDeletes;

    protected $filtros = [];
    protected $scopefilters = [];

    protected $dateFormat = 'Y-m-d H:i:s';

    public function getFiltros() {
        return $this->filtros;
    }

    public function getScopeFiltros() {
        return $this->scopefilters;
    }
}
