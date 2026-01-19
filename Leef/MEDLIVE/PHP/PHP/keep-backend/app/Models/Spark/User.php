<?php

namespace App\Models\Spark;

use Illuminate\Database\Eloquent\Model;

class User extends Model {
    protected $fillable = [ 'additionalcontent','created','entity_lock','modified','version','email','firstname','lastname','locale','name','password','phone','client_id' ];
    protected $table = 'mywms_user';
    protected $connection = 'spark';
    public $timestamps = false;
}


