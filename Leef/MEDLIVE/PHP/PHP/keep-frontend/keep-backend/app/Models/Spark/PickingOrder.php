<?php

namespace App\Models\Spark;

use Illuminate\Database\Eloquent\Model;

class PickingOrder extends Model {
    protected $fillable = [ 'additionalcontent','created','entity_lock','modified','version','customerordernumber','manualcreation','number','prio','state','client_id','destination_id','operator_id','strategy_id','executedmachineintegration','logs' ];
    protected $table = 'los_pickingorder';
    protected $connection = 'spark';
    public $timestamps = false;
}

