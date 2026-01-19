<?php

namespace App\Models;

use Cache;
use DB;

use App\Models\Protheus\SA4;
use App\Models\Protheus\DA3;
use App\Models\Protheus\SF2;
use App\Models\Protheus\SC9;

class Romaneio extends KeepModel {
    protected $fillable = ['carga','descricao','transportadora','recno_sa4','veiculo','recno_da3','montado','recno_da4','motorista'];
    protected $guarded = ['id'];
    protected $table = 'romaneios';
    protected $primaryKey = 'id';

    protected static function booted() {
        static::creating(function ($registro) {
            $registro->carga = Romaneio::geraNumCarga();
        });

        static::deleted(function ($registro) {
            RomaneioItem::where('idromaneio', $registro->id)->delete();
        });
    }

    public function itens() {
        return $this->hasMany(RomaneioItem::class, 'idromaneio');
    }

    public function rel_transportadora() {
        return $this->belongsTo(SA4::class, 'recno_sa4');
    }

    public static function geraNumCarga() {
        $prox = Cache::get('prox_romaneio_carga', null);
        if (!$prox) {
            $prox = Romaneio::max('carga');
            if (!$prox) {
                $prox = 'A00000';
            }
        }
        $prox++;
        Cache::put('prox_romaneio_carga', $prox);
        return $prox;
    }

    public static function montaCarga(Romaneio $romaneio) {
        try {
            DB::beginTransaction();
            $sa4 = SA4::find($romaneio->recno_sa4);
            $da3 = $romaneio->recno_da3 ? DA3::find($romaneio->recno_da3) : null;
            foreach ($romaneio->itens as $nota) {
                $sf2 = SF2::find($nota->recno_sf2, ['F2_FILIAL','F2_DOC','F2_MDTCARG','F2_MHRCARG','F2_CARGATR','F2_VEICUL1','R_E_C_N_O_']);
                if (!$sf2) {
                    $sf2 = SF2::where('F2_CHVNFE', $nota->chavenf)->first(['F2_FILIAL','F2_DOC','F2_MDTCARG','F2_MHRCARG','F2_CARGATR','F2_VEICUL1','R_E_C_N_O_']);
                    if (!$sf2) {
                        throw new \Exception("Nota fiscal não encontrada: " . $nota->chavenf);
                    }
                }
                $sf2->F2_CARGA = $romaneio->carga;
                $sf2->F2_MDTCARG = date('Ymd');
                $sf2->F2_MHRCARG = date('H:i');
                $sf2->F2_CARGATR = $sa4->A4_COD;
                if ($da3) {
                    $sf2->F2_VEICUL1 = $da3->DA3_COD;
                }
                $sf2->save();

                SC9::where(['C9_FILIAL' => $sf2->F2_FILIAL, 'C9_NFISCAL' => $sf2->F2_DOC])->update([
                    'C9_CARGA' => $romaneio->carga,
					'C9_MDTCARG' => date('Ymd'),
					'C9_MHRCARG' => date('H:i'),
					'C9_CARGATR' => $sa4->A4_COD
                ]);
            }
            $romaneio->montado = date('Y-m-d H:i:s');
            $romaneio->save();
            DB::commit();
            return $romaneio;
        } catch (\Exception $ex) {
            DB::rollBack();
            return null;
        }
        
    }

    public static function desmontaCarga(Romaneio $romaneio) {
        try {
            DB::beginTransaction();
            SF2::where('F2_CARGA', $romaneio->carga)->update([
                'F2_CARGA' => '',
                'F2_MDTCARG' => '',
                'F2_MHRCARG' =>'',
                'F2_CARGATR' => '',
                'F2_VEICUL1' => ''
            ]);

            SC9::where('C9_CARGA', $romaneio->carga)->update([
                'C9_CARGA' => '',
                'C9_MDTCARG' => '',
                'C9_MHRCARG' => '',
                'C9_CARGATR' => ''
            ]);

            $romaneio->montado = null;
            $romaneio->save();
            
            DB::commit();
            return $romaneio;
        } catch (\Exception $ex) {
            DB::rollBack();
            return null;
        }
    }
}

