<?php

namespace App\Models;

class JobLog extends KeepModel {
    protected $fillable = [ 'job','texto' ];
    protected $guarded = ['idlog'];
    protected $table = 'job_logs';
    protected $primaryKey = 'idlog';
}