<?php

namespace App\Models\Spark;

use Illuminate\Database\Eloquent\Model;

class Lot extends Model {
    protected $fillable = [ 'additionalcontent','created','entity_lock','modified','version','age','bestbeforeend','code','lot_date','depth','height','name','usenotbefore','volume','weight','width','client_id','itemdata_id' ];
    protected $table = 'mywms_lot';
    protected $connection = 'spark';
    public $timestamps = false;
}


