<?php

namespace App\Models\Spark;

use Illuminate\Database\Eloquent\Model;

class StorageReq extends Model {
    protected $fillable = [ 'additionalcontent','created','entity_lock','modified','version','number','prio','requeststate','client_id','destination_id','unitload_id' ];
    protected $table = 'los_storagereq';
    protected $connection = 'spark';
    public $timestamps = false;

    public function unitload() {
        return $this->belongsTo(UnitLoad::class, 'unitload_id');
    }
}


