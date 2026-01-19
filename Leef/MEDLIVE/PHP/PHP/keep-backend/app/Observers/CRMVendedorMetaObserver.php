<?php

namespace App\Observers;

use Carbon\Carbon;

use App\Models\CRM\VendedorMeta;
use App\Models\CRM\NucleoVendedor;
use App\Models\CRM\NucleoMeta;
use App\Models\Protheus\SA3;

class CRMVendedorMetaObserver
{
    /**
     * Handle the vendedor meta "created" event.
     *
     * @param  \App\Models\CRM\VendedorMeta  $vendedorMeta
     * @return void
     */
    public function created(VendedorMeta $vendedorMeta) {
        if ($vendedorMeta->idnucleo) {
            $this->atualizaMetaNucleo($vendedorMeta);
        }
    }

    /**
     * Handle the vendedor meta "updated" event.
     *
     * @param  \App\Models\CRM\VendedorMeta  $vendedorMeta
     * @return void
     */
    public function updated(VendedorMeta $vendedorMeta) {
        if ($vendedorMeta->idnucleo) {
            $this->atualizaMetaNucleo($vendedorMeta);
            //Atualiza SA3 se o periodo for o do mês corrente
            $periodo = Carbon::create($vendedorMeta->periodo);
            if ($periodo->format('Y-m') == date('Y-m') && $vendedorMeta->isDirty('meta')) {
                if ($sa3 = SA3::where('A3_COD', $vendedorMeta->codigo_protheus)->first()) {
                    $sa3->update(['A3_MMETA' => $vendedorMeta->meta]);
                }

            }
        }
    }

    /**
     * Handle Creating Method
     */
    public function creating(VendedorMeta $vendedorMeta) {
        if (!isset($vendedorMeta->idnucleo)) {
            $vendedorMeta->idnucleo = NucleoVendedor::firstOrNew(['codigo_protheus' => $vendedorMeta->codigo_protheus])->idnucleo;
        }
    }

    /**
     * Handle Deleted Method
     */
    public function deleted(VendedorMeta $vendedorMeta) {
        $this->atualizaMetaNucleo($vendedorMeta);
    }

    /**
     * Métodos privados
     */
    private function atualizaMetaNucleo(VendedorMeta $vendedorMeta) {
        $metaNucleo = NucleoMeta::firstOrCreate(['periodo' => $vendedorMeta->periodo, 'idnucleo' => $vendedorMeta->idnucleo], ['meta' => 0]);
        $vendedores = VendedorMeta::where(['periodo' => $vendedorMeta->periodo, 'idnucleo' => $vendedorMeta->idnucleo])->get();
        $metaNucleo->meta = $vendedores->sum('meta');
        $metaNucleo->save();
    }
}
