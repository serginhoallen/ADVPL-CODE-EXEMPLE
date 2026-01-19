<?php

namespace App\Models\Spark;

use Illuminate\Database\Eloquent\Model;

class StockUnit extends Model {
    protected $fillable = [ 'additionalcontent','created','entity_lock','modified','version','amount','madetoorder','reservedamount','serialnumber','strategydate','client_id','itemdata_id','lot_id','unitload_id' ];
    protected $table = 'mywms_stockunit';
    protected $connection = 'spark';
    public $timestamps = false;

    public function produto() {
        return $this->belongsTo(ItemData::class, 'itemdata_id');
    }

    public function lote() {
        return $this->belongsTo(Lot::class, 'lot_id');
    }
}


