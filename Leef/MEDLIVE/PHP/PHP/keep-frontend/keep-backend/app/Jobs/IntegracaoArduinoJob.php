<?php

namespace App\Jobs;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use GuzzleHttp\Client;
use Log;

use App\Models\Arduino\Sensor;
use App\Models\Arduino\Medicao;

class IntegracaoArduinoJob implements ShouldQueue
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
        $sensores = Sensor::where('ativo', true)->get();
        foreach ($sensores as $sensor) {
            $client = new Client([ 'base_uri' => "http://$sensor->host" ]);
            try {
                $medicao = json_decode($client->get('')->getBody());
                Medicao::create([
                    'idsensor' => $sensor->idsensor,
                    'temperatura' => floatval($medicao->variables->temperature),
                    'umidade' => floatval($medicao->variables->humidity),
                    'datahora' => date('Y-m-d H:i:s'),
                    'timestamp' => time()
                ]);
            } catch (\Exception $ex) {
                Log::error($ex->getMessage());
            }
        }
    }
}
