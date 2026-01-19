<?php

namespace App\Models;

class EspecialidadeXDatasus extends KeepModel {
    protected $fillable = ['idespecialidade_medlive','idespecialidade_datasus'];
    protected $guarded = ['id'];
    protected $table = 'especialidade_x_datasus';
    protected $primaryKey = 'id';
}




