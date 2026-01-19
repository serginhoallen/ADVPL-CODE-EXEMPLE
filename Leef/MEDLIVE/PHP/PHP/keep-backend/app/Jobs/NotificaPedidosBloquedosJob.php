<?php

namespace App\Jobs;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use DB;
use Mail;

use App\Models\Integracao;
use App\Mail\PedidosBloqueadosMail;

class NotificaPedidosBloquedosJob implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    /**
     * Create a new job instance.
     *
     * @return void
     */
    public function __construct()
    {
        //
    }

    /**
     * Execute the job.
     *
     * @return void
     */
    public function handle() {
        $integracao = Integracao::firstOrCreate(['origem' => 'protheus', 'destino' => 'email', 'alvo' => 'pedidos_bloq_regra'], ['dados' => '0']);
        $dados = DB::connection('protheus')
            ->table('SC5010')
            ->distinct()
            ->select('C5_NUM','A1_COD','A1_LOJA','A1_NOME','A3_COD','A3_NOME','C5_EMISSAO')
            ->join('SA1010', function($join){
                $join->on('A1_FILIAL', '=', DB::raw('SUBSTRING(C5_FILIAL, 3, 2)'));
                $join->on('A1_COD', '=', 'C5_CLIENTE');
                $join->on('A1_LOJA', '=', 'C5_LOJACLI');
            })
            ->join('SA3010', function($join){
                $join->on('A3_FILIAL', '=', DB::raw('SUBSTRING(C5_FILIAL, 3, 2)'));
                $join->on('A3_COD', '=', 'C5_VEND1');
            })
            ->leftJoin('SC9010', function($join){
                $join->on('C9_FILIAL', '=', 'C5_FILIAL');
                $join->on('C9_PEDIDO', '=', 'C5_NUM');
            })
            ->where('SC5010.D_E_L_E_T_', '<>', '*')
            ->where('C5_BLQ', '=', '1')
            ->whereNull('C9_PEDIDO')
            ->where('A1_SATIV1', '=', '000002')
            ->get();
        if (count($dados) >= 10 && intval($integracao->dados) < 10) {
            $message = (new PedidosBloqueadosMail($dados))->onQueue('notifica_pedidos_bloq');
            Mail::to('liberacoes@medlive.com.br')->queue($message);
        }
        $integracao->ultima = date('Y-m-d H:i:s');
        $integracao->dados = strval(count($dados));
        $integracao->save();
    }
}