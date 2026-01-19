<?php

namespace App\Models\Spark;

use Illuminate\Database\Eloquent\Model;
use DB;

class CustomerOrder extends Model {
    protected $fillable = [ 'additionalcontent','created','entity_lock','modified','version','customername','customernumber','delivery','documenturl','dtype','externalid','externalnumber','labelurl','number','prio','state',
                            'client_id','destination_id','printstrategy_id','strategy_id' ];
    protected $table = 'los_customerorder';
    protected $connection = 'spark';
    public $timestamps = false;

    public function itens() {
        return $this->hasMany(CustomerPos::class, 'order_id');
    }

    public function detalhes() {
        return $this->belongsTo(CustomerOrderDetail::class, 'id','order_id');
    }

    public function scopeWherePedido($query, $pedido) {
        $query->where(DB::raw('substring(externalnumber, 12, 6)'), $pedido);
    }

    public function getUnitizadorExpedicao() {
        $sql = "select max(mu.labelid) as label
                from los_customerorder l
                join los_customerpos lc on lc.order_id = l.id 
                join los_pickingpos lp on lp.customerorderposition_id = lc.id
                join los_pickingorder lp2 on lp2.id = lp.pickingorder_id
                join los_pickingunitload lp3 on lp3.pickingorder_id = lp2.id
                join spk_pickingunitloadext sp on sp.pickingunitload_id = lp3.id
                join mywms_unitload mu on mu.id = lp3.unitload_id 
                where l.id = {$this->id} and sp.numberofpackages > 0";
        $rs = DB::connection('spark')->select(DB::raw($sql));
        if (count($rs) > 0) {
            return $rs[0]->label;
        }
        return '';
    }
}


