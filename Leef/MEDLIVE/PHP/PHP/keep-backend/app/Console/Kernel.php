<?php

namespace App\Console;

use Illuminate\Console\Scheduling\Schedule;
use Illuminate\Foundation\Console\Kernel as ConsoleKernel;
use Carbon\Carbon;

class Kernel extends ConsoleKernel
{
    /**
     * The Artisan commands provided by your application.
     *
     * @var array
     */
    protected $commands = [
        //
    ];

    /**
     * Define the application's command schedule.
     *
     * @param  \Illuminate\Console\Scheduling\Schedule  $schedule
     * @return void
     */
    protected function schedule(Schedule $schedule) {
        $schedule->call(function (){
            $integracao = \App\Models\Integracao::firstOrCreate(['origem' => 'simfrete', 'destino' => 'intranet', 'alvo' => 'importar_notas']);
            $params =  [ 'data' => date('Y-m-d') ];
            \App\Jobs\IntegracaoSimFreteJob::dispatch('importar_notas', $params)->onQueue('integracao_simfrete');
            $integracao->update(['ultima' => date('Y-m-d H:i:s')]);

            $integracao = \App\Models\Integracao::firstOrCreate(['origem' => 'simfrete', 'destino' => 'intranet', 'alvo' => 'importar_docs_transporte']);
            $params =  [ 'data' => date('Y-m-d') ];
            \App\Jobs\IntegracaoSimFreteJob::dispatch('importar_docs_transporte', $params)->onQueue('integracao_simfrete');
            $integracao->update(['ultima' => date('Y-m-d H:i:s')]);

            $integracao = \App\Models\Integracao::firstOrCreate(['origem' => 'simfrete', 'destino' => 'intranet', 'alvo' => 'importar_faturas']);
            $params =  [ 'data' => date('Y-m-d') ];
            \App\Jobs\IntegracaoSimFreteJob::dispatch('importar_faturas', $params)->onQueue('integracao_simfrete');
            $integracao->update(['ultima' => date('Y-m-d H:i:s')]);

            \App\Jobs\DiversosJob::dispatch('enviaRelatorioVisitas')->onQueue('diversos');
        })->dailyAt('23:45');
        $schedule->call(function (){
            \App\Jobs\DesligaColaboradorJob::dispatch()->onQueue('deslig_colaborador');
        })->dailyAt('20:00');
        $schedule->call(function (){
            \App\Jobs\IntegracaoSparkJob::dispatch('A')->onQueue('spark_coleta');
            \App\Jobs\IntegracaoSparkJob::dispatch('S')->onQueue('spark_coleta');
            // \App\Jobs\IntegracaoSparkJob::dispatch('Z')->onQueue('spark_outros');
            \App\Jobs\IntegracaoSparkJob::dispatch('P')->onQueue('coleta_grafana');
        })->everyFiveMinutes()->between('5:00', '04:00');
        $schedule->call(function (){
            \App\Jobs\IntegracaoLojaIntegradaJob::dispatch()->onQueue('agilmed');
        })->everyThirtyMinutes();
        $schedule->call(function (){
            \App\Jobs\NotificaPedidosBloquedosJob::dispatch()->onQueue('notifica_pedidos_bloq');
            \App\Jobs\IntegracaoPharmalinkJob::dispatch('preenchePedido')->onQueue('pharmalink');
            \App\Jobs\IntegracaoPharmalinkJob::dispatch('retornaPedido')->onQueue('pharmalink');
            \App\Jobs\IntegracaoPharmalinkJob::dispatch('retornaNota')->onQueue('pharmalink');
            \App\Jobs\IntegracaoInterPlayersJob::dispatch('consulta_status_ped_compra')->onQueue('interplayers');
            \App\Jobs\IntegracaoInterPlayersJob::dispatch('consulta_retorno_ped_compra')->onQueue('interplayers');
        })->everyTenMinutes();
        $schedule->call(function (){
            \App\Jobs\IARecorrenciaJob::dispatch(Carbon::now()->subDay()->format('Y-m-d'), 'emails')->onQueue('recorrencia');
        })->weeklyOn(1, '6:00');
        $schedule->call(function (){
            \App\Jobs\IARecorrenciaJob::dispatch(Carbon::now()->subDay()->format('Y-m-d'), 'emails')->onQueue('recorrencia');
        })->weeklyOn(4, '6:00');
        $schedule->call(function (){
            \App\Jobs\IARecorrenciaJob::dispatch(Carbon::now()->subDay()->format('Y-m-d'), 'relatorio_semanal')->onQueue('recorrencia');
        })->weeklyOn(5, '6:00');
        $schedule->call(function (){
            \App\Jobs\IARecorrenciaJob::dispatch(Carbon::now()->subDay()->format('Y-m-d'), 'metricas')->onQueue('recorrencia');
            \App\Jobs\IARecorrenciaJob::dispatch(Carbon::now()->subDay()->format('Y-m-d'), 'atualiza')->onQueue('recorrencia');
            \App\Jobs\IASituacaoClientesJob::dispatch()->onQueue('situacao_clientes');
            \App\Jobs\IASituacaoClientesJob::dispatch('situacao_cliente_mes')->onQueue('situacao_clientes');
            \App\Jobs\IntegracaoSparkJob::dispatch('J')->onQueue('spark_coleta');
            \App\Jobs\IntegracaoInterPlayersJob::dispatch('envia_estoques')->onQueue('interplayers');
            \App\Jobs\IntegracaoSimFreteJob::dispatch('ajusta_faturas', $params)->onQueue('integracao_simfrete');
        })->dailyAt('5:00');
        $schedule->call(function (){
            \App\Jobs\EnviaEmailFabricanteJob::dispatch(Carbon::now())->onQueue('emailfabricante');
            \App\Jobs\DiversosJob::dispatch('atualizarRegistros')->onQueue('diversos');
            \App\Jobs\DiversosJob::dispatch('atualizarOrcamento')->onQueue('diversos');
        })->dailyAt('7:00');
        $schedule->call(function (){
            // \App\Jobs\DiversosJob::dispatch('ajustaReservas')->onQueue('diversos');
        })->dailyAt('3:00');
        $schedule->call(function (){
            \App\Jobs\LembretesJob::dispatch()->onQueue('lembretes');
            \App\Jobs\IntegracaoSparkJob::dispatch('X')->onQueue('spark_coleta_seg');
            \App\Jobs\IntegracaoSparkJob::dispatch('L')->onQueue('spark_coleta');
            \App\Jobs\IntegracaoPharmalinkJob::dispatch('sincronizar')->onQueue('pharmalink');
            \App\Jobs\IntegracaoInterPlayersJob::dispatch('proc_alterados')->onQueue('interplayers');
            \App\Jobs\IntegracaoInterPlayersJob::dispatch('env_prepedido')->onQueue('interplayers');
            \App\Jobs\IntegracaoInterPlayersJob::dispatch('ret_pedidos')->onQueue('interplayers');
            \App\Jobs\IntegracaoInterPlayersJob::dispatch('atu_protheus')->onQueue('interplayers');
            \App\Jobs\IntegracaoInterPlayersJob::dispatch('preenche_ped')->onQueue('interplayers');
            \App\Jobs\IntegracaoInterPlayersJob::dispatch('envia_prepedido_compra')->onQueue('interplayers');
            \App\Jobs\IntegracaoInterPlayersJob::dispatch('ret_pedidos_compra')->onQueue('interplayers');
        })->everyMinute()->between('5:00', '04:00');
        $schedule->call(function (){
            \App\Models\CRM\VendedorMeta::preparaMetas();
        })->monthly();
        $schedule->call(function (){
            \App\Jobs\IntegracaoInterPlayersJob::dispatch('envia_retorno')->onQueue('interplayers');
            \App\Jobs\IntegracaoInterPlayersJob::dispatch('envia_nf')->onQueue('interplayers');
        })->hourly();
    }

    /**
     * Register the commands for the application.
     *
     * @return void
     */
    protected function commands()
    {
        $this->load(__DIR__.'/Commands');

        require base_path('routes/console.php');
    }
}
