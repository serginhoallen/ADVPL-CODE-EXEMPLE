<?php

namespace App\Models\Spark;

use Illuminate\Database\Eloquent\Model;

class StorLoc extends Model {
    protected $fillable = [ 'additionalcontent','created','entity_lock','modified','version','xpos','ypos','zpos','allocation','allocationstate','field','fieldindex','name','orderindex','plccode','scancode','stocktakingdate','client_id','area_id','cluster_id','currenttcc','rack_id','type_id','zone_id' ];
    protected $table = 'los_storloc';
    protected $connection = 'spark';
    public $timestamps = false;
}


