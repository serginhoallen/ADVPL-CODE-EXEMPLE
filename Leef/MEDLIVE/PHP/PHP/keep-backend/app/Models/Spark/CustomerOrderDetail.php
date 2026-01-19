<?php

namespace App\Models\Spark;

use Illuminate\Database\Eloquent\Model;

class CustomerOrderDetail extends Model {
    protected $fillable = [ 'additionalcontent','created','entity_lock','modified','version','carriercode','carrierlevelservice','carriername','carrierroute','customerdepartment','customeraddress','customercity','customercontact','customercountry','customerdistrict','customername','customernumber','customerphone','customerstate','customertaxid','customerzip','deliverygroup','deliverygroupdate','deliverygroupindex','labellocale','labeltype','orderid','orderindex','ordertype','ordernotes','pluscode','priochangecode','senderaddress','sendercity','sendercontact','sendercountry','senderdistrict','sendername','senderphone','senderstate','sendertaxid','senderzip','shipment','tradegroup','client_id','order_id','transfernumber','informedweight' ];
    protected $table = 'los_customerorderdetails';
    protected $connection = 'spark';
    public $timestamps = false;
}