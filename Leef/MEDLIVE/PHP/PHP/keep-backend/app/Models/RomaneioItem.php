<?php

namespace App\Models;

use App\Models\Protheus\SF2;

class RomaneioItem extends KeepModel {
    protected $fillable = ['chavenf','notafiscal','recno_sf2','idromaneio'];
    protected $guarded = ['id'];
    protected $table = 'romaneios_itens';
    protected $primaryKey = 'id';

    protected static function booted() {
        static::creating(function ($registro) {
            $sf2 = SF2::where('F2_CHVNFE', $registro->chavenf)->first();
            if ($sf2) {
                $registro->notafiscal = $sf2->F2_DOC;
                $registro->recno_sf2 = $sf2->R_E_C_N_O_;
            }
        });
    }
}

