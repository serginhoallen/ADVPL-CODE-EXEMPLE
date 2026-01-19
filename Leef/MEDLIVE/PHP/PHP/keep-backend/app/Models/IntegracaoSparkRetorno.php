<?php

namespace App\Models;

use DB;
use Carbon\Carbon;
use Illuminate\Database\Eloquent\SoftDeletes;
use Cache;

use App\Models\Protheus\SC5;
use App\Models\Protheus\SF2;
use App\Models\Spark\CustomerOrder;

class IntegracaoSparkRetorno extends BaseModel {
    use SoftDeletes;
    
    protected $fillable = ['filial','pedido','produto','item','lote','sequencia','qtd_coletada','ordem','notafiscal','serie','chavenf','req_protheus','ret_protheus','upd_spark','validade','volumes_pedido','peso_pedido','etiqueta_imp','geracao_nf','cancelado','mensagem'];
    protected $table = 'integracao_spark_retornos';
    public $timestamps = false;

    public function pedidoprotheus() {
        return $this->belongsTo(SC5::class, 'pedido', 'C5_NUM')->select('C5_FILIAL','C5_NUM','C5_CLIENTE','C5_LOJACLI','C5_EMISSAO');
    }

    /**
     * Impressao de etiquetas
     * 
     *
    **/
    public static function imprimirEtiqueta($ordem, $notafiscal, $volumes, $filial) {
        if ($filial == '0105') {
            $par_impressora = 'zebra_etiquetas_amarelas_sp';
            $par_cache = 'ult_impressao_sp';
        } else {
            $par_impressora = 'zebra_etiquetas_amarelas';
            $par_cache = 'ult_impressao';
        }
        $ips = Parametro::getParametro($par_impressora);
        $ips = explode(';', $ips);
        if (count($ips) > 0) {
            $p = Cache::get($par_cache, 0);
            $p++;
            if ($p > count($ips)-1) {
                $p = 0;
            }
            Cache::put($par_cache, $p);
            $ip = $ips[$p];
        } else {
            $ip = config('spark.impressora_expedicao');
        }

        $modelo = config('spark.zpl_expedicao');
        $registros = collect();

        if ($filial == '0101') {
            $datahora = Carbon::now();
            $customOrder = CustomerOrder::where('externalnumber', $ordem)->first();
            $registros = IntegracaoSparkRetorno::where('notafiscal', $notafiscal)->get();
            $label = $customOrder->getUnitizadorExpedicao();
            
            //Substitui Parametros
            $modelo = str_replace('[CUNAM]', $customOrder->detalhes->customername, $modelo);
            $modelo = str_replace('[CUADDR]', $customOrder->detalhes->customeraddress, $modelo);
            $modelo = str_replace('[CUCITY]', $customOrder->detalhes->customercity, $modelo);
            $modelo = str_replace('[COURIER]', $customOrder->detalhes->carriername, $modelo);
            $modelo = str_replace('[ORDERID]', $customOrder->detalhes->orderid, $modelo);
            $modelo = str_replace('[CUZIP]', $customOrder->detalhes->customerzip, $modelo);
            $modelo = str_replace('[VOLTOT]', $volumes, $modelo);
            $modelo = str_replace('[SHIPMENT]', substr($customOrder->detalhes->shipment, 0, 4), $modelo);
            $modelo = str_replace('[DATE]', $datahora->format('d/m/Y'), $modelo);
            $modelo = str_replace('[TIME]', $datahora->format('H:i:s'), $modelo);
            $modelo = str_replace('[NF]', $notafiscal, $modelo);
            $modelo = str_replace('[COPIES]', $volumes, $modelo);
            $modelo = str_replace('[COUROUT]', $customOrder->detalhes->carrierroute, $modelo);
            $modelo = str_replace('[ULLABEL]', $label, $modelo);
            $modelo = str_replace('[TRACEBOXCODE]', $label, $modelo);
        } else if ($filial == '0105') {
            $datahora = Carbon::now();
            $sf2 = SF2::where(['F2_FILIAL' => '0105', 'F2_DOC' => $notafiscal])->first();
            
            //Substitui Parametros
            $modelo = str_replace('[CUNAM]', $sf2->cliente->A1_NREDUZ, $modelo);
            $modelo = str_replace('[CUADDR]', tirarAcentos($sf2->cliente->A1_END . ' ' . $sf2->cliente->A1_COMPLEM . '-' . $sf2->cliente->A1_BAIRRO), $modelo);
            $modelo = str_replace('[CUCITY]', tirarAcentos($sf2->cliente->A1_MUN . '-' . $sf2->cliente->A1_EST), $modelo);
            $modelo = str_replace('[COURIER]', tirarAcentos($sf2->transportadora->A4_NREDUZ), $modelo);
            $modelo = str_replace('[ORDERID]', $ordem, $modelo);
            $modelo = str_replace('[CUZIP]', $sf2->cliente->A1_CEP, $modelo);
            $modelo = str_replace('[VOLTOT]', $sf2->F2_VOLUME1, $modelo);
            $modelo = str_replace('[SHIPMENT]', '0', $modelo);
            $modelo = str_replace('[DATE]', $datahora->format('d/m/Y'), $modelo);
            $modelo = str_replace('[TIME]', $datahora->format('H:i:s'), $modelo);
            $modelo = str_replace('[NF]', $notafiscal, $modelo);
            $modelo = str_replace('[COPIES]', $sf2->F2_VOLUME1, $modelo);
            $modelo = str_replace('[COUROUT]', '', $modelo);
            $modelo = str_replace('[ULLABEL]', '', $modelo);
            $modelo = str_replace('[TRACEBOXCODE]', '', $modelo);
        }

        try {
            $fp = pfsockopen($ip, 9100);
            fputs($fp, $modelo);
            fclose($fp);

            
            $registros->each(function($item) { $item->update(['etiqueta_imp' => date('Y-m-d H:i:s')]); });

            return ['erro' => false, 'mensagem' => 'Impressão realizada!'];
        } catch (\Exception $e) {
            return ['erro' => true, 'mensagem' => 'Falha ao tentar imprimir!'];
        }
    }

}