<?php

namespace App\Models\Spark;

use Illuminate\Database\Eloquent\Model;

class CustomerPos extends Model {
    protected $fillable = [ 'additionalcontent','created','entity_lock','modified','version','amount','amountpicked','externalid','index','number','partitionallowed','serialnumber','state','client_id','itemdata_id','lot_id',
                            'order_id','shopstorloc','minimumresidualdays' ];
    protected $table = 'los_customerpos';
    protected $connection = 'spark';
    public $timestamps = false;

    public function produto() {
        return $this->belongsTo(ItemData::class, 'itemdata_id');
    }

    public function lote() {
        return $this->belongsTo(Lot::class, 'lot_id');
    }
}
