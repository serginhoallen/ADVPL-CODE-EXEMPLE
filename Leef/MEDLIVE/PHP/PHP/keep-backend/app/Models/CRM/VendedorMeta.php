<?php

namespace App\Models\CRM;

use App\Models\KeepModel;
use App\Models\Protheus;
use Carbon\Carbon;

class VendedorMeta extends KeepModel {
    protected $fillable = ['codigo_protheus','periodo','meta','idnucleo','faturado','data_fechamento','tipo'];
    protected $guarded = ['idvendedor_meta'];
    protected $table = 'crm_vendedores_metas';
    protected $primaryKey = 'idvendedor_meta';
    protected $appends = [ 'nome','nucleo' ];
    protected $filtros = ['nucleo.nome','vendedor.A3_NOME'];

    public function vendedor() {
        return $this->belongsTo(Protheus\SA3::class, 'codigo_protheus', 'A3_COD');
    }

    public function nucleo() {
        return $this->belongsTo(Nucleo::class, 'idnucleo', 'idnucleo');
    }

    //Acessors
    public function getNomeAttribute() {
        if (isset($this->codigo_protheus)) {
            $vendedor = Protheus\SA3::where('A3_COD', $this->codigo_protheus)->first();
            return @$vendedor->A3_NOME ?? null;
        }
        return null;
    }

    public function getNucleoAttribute() {
        if (isset($this->idnucleo)) {
            return Nucleo::findOrNew($this->idnucleo)->descricao;
        }
        return null;
    }

    public function getHistoricoAttribute() {
        $periodo = Carbon::now()->setDay(1)->subMonths(13);
        $metas = VendedorMeta::where('codigo_protheus', $this->codigo_protheus)->get();
        $historico = [];
        for ($i=1; $i<13; $i++) { 
            $periodo->addMonth();
            $meta = $metas->firstWhere('periodo', $periodo->format('Y-m-d'));
            array_push($historico, [
                'periodo' => $periodo->format('m/Y'), 
                'valor' => floatval(@$meta->meta ?? 0)
            ]);
        }
        return $historico;
    }

    /**
     * Cria as metas para cada vendedor ativo todo mês. 
     * Usado no Kernel para criar automáticamente
     */
    public static function preparaMetas() {
        foreach (Protheus\SA3::where('A3_MSBLQL', '2')->cursor() as $vendedor) {
            if ($vendedor->A3_TIPO == 'I') {
                if ($nucleo = NucleoVendedor::where('codigo_protheus', $vendedor->A3_COD)->first()) {
                    VendedorMeta::updateOrCreate([
                        'codigo_protheus' => $vendedor->A3_COD,
                        'periodo' => date('Y-m-') . '01'
                    ], [
                        'idnucleo' => $nucleo->idnucleo,
                        'tipo' => 'I'
                    ]);
                }
            } elseif ($vendedor->A3_TIPO == 'E') {
                VendedorMeta::updateOrCreate([
                    'codigo_protheus' => $vendedor->A3_COD,
                    'periodo' => date('Y-m-') . '01'
                ], [
                    'tipo' => 'E'
                ]);
            }
        }
    }

    /**
     * Metas dos ultimos 12 meses de cada registro
     */
    public function scopeUltimos12Meses($query) {
        $periodo = Carbon::now()->setDay(1)->subMonths(13);
        for ($i=1; $i<13; $i++) { 
            $periodo->addMonth();
            $dt = $periodo->format('Y-m-d');
            $query->selectRaw("COALESCE((SELECT TOP 1 meta FROM crm_vendedores_metas v WHERE v.codigo_protheus = crm_vendedores_metas.codigo_protheus AND v.periodo = '{$dt}' AND deleted_at IS NULL), 0) AS MES_". $i);
        }
    }
}