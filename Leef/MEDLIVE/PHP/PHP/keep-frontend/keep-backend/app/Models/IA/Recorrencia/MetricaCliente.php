<?php

namespace App\Models\IA\Recorrencia;

use Illuminate\Database\Eloquent\Model;
use App\Models\IA\Cliente;

class MetricaCliente extends Model {
    protected $fillable = [ 'data','idcliente','ult_compra','dias_ult_compra','media_dias_compra','maior_dia','freq_maior_dia','maior_dia_semana',
                            'freq_maior_dia_semana','maior_semana','freq_maior_semana','maior_quinzena','freq_maior_quinzena','perfil','idfabricante',
                            'idvendedor','idsegmento','ticket_medio','qtd_media','freq_compras_mes','origem' ];
    protected $guarded = ['idmetrica'];
    protected $table = 'ia_recorrenciaclientes_metricas';
    protected $primaryKey = 'idmetrica';
    public $timestamps = false;

    //Relations
    public function cliente() {
        return $this->belongsTo(Cliente::class, 'idcliente', 'idcliente');
    }

    public function vendedor() {
        return $this->belongsTo(Vendedor::class, 'idvendedor', 'idvendedor');
    }

    /**
     * Apenas ultimo registro de compra
     */
    public function scopeApenasUltimaCompra($query) {
        $subquery = DB::table('ia_recorrencias_metricas')
            ->selectRaw('idcliente AS idcli, idproduto AS idprod, MAX(idmetrica) AS idmet')
            ->groupBy('idcliente', 'idproduto');
        $query->joinSub($subquery, 'ult', function($join){
            $join->on('ia_recorrencias_metricas.idmetrica', '=', 'ult.idmet');
        });
    }
}