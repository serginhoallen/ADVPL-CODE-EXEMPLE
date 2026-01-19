<?php

namespace App\Models\Spark;

use Illuminate\Database\Eloquent\Model;

class UnitLoad extends Model {
    protected $fillable = [ 'dtype','additionalcontent','created','entity_lock','modified','version','location_index','labelid','carrier','carrierunitloadid','opened','packagetype','stocktakingdate','weight','weightcalculated','weightmeasure','client_id','type_id','carrierunitload_id','storagelocation_id','heightmeasure' ];
    protected $table = 'mywms_unitload';
    protected $connection = 'spark';
    public $timestamps = false;

    public function stockunits() {
        return $this->hasMany(StockUnit::class, 'unitload_id');
    }
}


