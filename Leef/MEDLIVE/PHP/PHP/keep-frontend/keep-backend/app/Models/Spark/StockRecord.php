<?php

namespace App\Models\Spark;

use Illuminate\Database\Eloquent\Model;
use Carbon\Carbon;
use Illuminate\Support\Str;

class StockRecord extends Model {
    protected $fillable = [ 'additionalcontent','created','entity_lock','modified','version','activitycode','amount','amountstock','fromstockunitidentity','fromstoragelocation','fromunitload','itemdata','lot','operator','scale','serialnumber','tostockunitidentity','tostoragelocation','tounitload','type','unitloadtype','client_id' ];
    protected $table = 'los_stockrecord';
    protected $connection = 'spark';
    public $timestamps = false;

    public function lote() {
        return $this->belongsTo(Lot::class, 'lot', 'name');
    }

    public function storelocation() {
        return $this->belongsTo(StorLoc::class, 'fromstoragelocation', 'name');
    }
}