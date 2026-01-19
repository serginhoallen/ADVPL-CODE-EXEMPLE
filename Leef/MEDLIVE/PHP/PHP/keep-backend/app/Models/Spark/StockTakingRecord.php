<?php

namespace App\Models\Spark;

use Illuminate\Database\Eloquent\Model;

class StockTakingRecord extends Model {
    protected $fillable = [ 'additionalcontent','created','entity_lock','modified','version','clientno','countedquantity','countedstockid','itemno','locationname','lotno','madetoorder','plannedquantity','serialno','state','ultypeno','unitloadlabel','stocktakingorder_id','lotbestbeforeend' ];
    protected $table = 'los_stocktakingrecord';
    protected $connection = 'spark';
    public $timestamps = false;
}

