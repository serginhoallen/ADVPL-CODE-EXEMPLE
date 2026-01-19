<?php

namespace App\Models;

class BIGrafana extends BaseModel {
    protected $fillable = ['tipo','valor','diferenca'];
    protected $guarded = ['id'];
    protected $table = 'bi_grafana';
    protected $primaryKey = 'id';
}