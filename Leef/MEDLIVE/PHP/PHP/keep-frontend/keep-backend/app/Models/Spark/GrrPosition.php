<?php

namespace App\Models\Spark;

use Illuminate\Database\Eloquent\Model;

class GrrPosition extends Model {
    protected $fillable = [ 'additionalcontent','created','entity_lock','modified','version','amount','itemdata','lot','orderreference','positionnumber','qafault','qalock','receipttype','scale','state','stockunitstr','unitload','client_id','goodsreceipt_id','operator_id','relatedadvice_id','stockunit_id' ];
    protected $table = 'los_grrposition';
    protected $connection = 'spark';
    public $timestamps = false;
}


