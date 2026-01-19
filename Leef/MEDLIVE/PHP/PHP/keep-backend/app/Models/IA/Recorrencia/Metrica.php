<?php

namespace App\Models\IA\Recorrencia;

use Illuminate\Database\Eloquent\Model;
use App\Models\IA\Produto;
use App\Models\IA\Cliente;
use App\Models\IA\Fabricante;
use App\Models\Protheus\BI_FATURAMENTO;

use Carbon\Carbon;
use DB;

class Metrica extends Model {
    protected $fillable = [ 'data','idcliente','idproduto','ult_compra','dias_ult_compra','media_dias_compra','maior_dia','freq_maior_dia','maior_dia_semana',
                            'freq_maior_dia_semana','maior_semana','freq_maior_semana','maior_quinzena','freq_maior_quinzena','perfil','idfabricante',
                            'idvendedor','idsegmento','ticket_medio','qtd_media','freq_compras_mes','origem' ];
    protected $guarded = ['idmetrica'];
    protected $table = 'ia_recorrencias_metricas';
    protected $primaryKey = 'idmetrica';
    public $timestamps = false;

    //Relations
    public function cliente() {
        return $this->belongsTo(Cliente::class, 'idcliente', 'idcliente');
    }

    public function produto() {
        return $this->belongsTo(Produto::class, 'idproduto', 'idproduto');
    }

    public function vendedor() {
        return $this->belongsTo(Vendedor::class, 'idvendedor', 'idvendedor');
    }

    public function fabricante() {
        return $this->belongsTo(Fabricante::class, 'idfabricante', 'idfabricante');
    }

    /**
     * Retorna a sugestão de contato para um determinado a metrica
     */
    public function sugestaoContato() {
        $sugestao = Carbon::now();
        $ultima_compra = Carbon::create($this->ult_compra);
        switch ($this->perfil) {
            case 'Semanal':
                if ($sugestao->diffInDays($ultima_compra) < 7) {
                    $sugestao->addDays(7);
                }
                //Se menor, busca o melhor dia senão, é hoje
                while ($sugestao->dayOfWeekIso < $this->maior_dia_semana) {
                    $sugestao->addDay();
                }
                break;
            case 'Quinzenal':
                if ($sugestao->diffInDays($ultima_compra) < 15) {
                    $sugestao->addDays(15);
                }
                //Se a a quinzena de hoje é maior que a maior quinzena a sugestão é hoje (atrasado)
                //Senão, procura a semana
                $quinzena = $sugestao->day <= 15 ? 1 : 2;
                if ($quinzena <= $this->maior_quinzena){
                    //Se hoje tiver uma numero de semana menor que a recorrencia busca o primeiro dia da proxima semana
                    while ($sugestao->weekOfMonth < $this->maior_semana){
                        $sugestao->addDay();
                    }
                    //Procura o dia da semana
                    while ($sugestao->dayOfWeekIso < $this->maior_dia_semana) {
                        $sugestao->addDay();
                    }
                }
                break;
            case 'Mensal': 
                if ($sugestao->diffInDays($ultima_compra) < 30) {
                    $sugestao->addMonth();
                }
                while ($sugestao->day < $this->maior_dia) {
                    $sugestao->addDay();
                }
                break;
            default:
                if ($sugestao->diffInDays($ultima_compra) < 45) {
                    $sugestao->addDays(45);
                }
                while ($sugestao->day < $this->maior_dia) {
                    $sugestao->addDay();
                }
                break;
        }
        return $sugestao->format('Y-m-d');
    }

    /**
     * Campos adicionais referentes a ultima compra
     */
    public function ultimaCompra() {
        $ultimavenda = BI_FATURAMENTO::where(['CodProduto' => $this->produto->codigo, 'CodCliente' => $this->cliente->codigo, 'Loja' => $this->cliente->loja])
            ->orderByDesc('DataEmissao')->first();
        $this->attributes['ult_vlr_unit'] = floatval(@$ultimavenda->VlrUnitario);
        $this->attributes['ult_qtd'] = floatval(@$ultimavenda->Qtde);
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

    /**
     * Status de interacao
     */
    public function status() {
        $status = Status::where(['idcliente' => $this->idcliente, 'idproduto' => $this->idproduto])->first();
        $this->attributes['status'] = @$status->status ?? null;
    }
}