<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Http;

use App\Models\Chamada;
use App\Models\Protheus\SA1;

class NativeController extends ResourceController {
    public function efetuarChamada(Request $request, $destino) {
        $destino = preg_replace("/[^0-9]/", "", $destino );
        $user = auth()->user();
        if ($user->ramal) {
            $chamada =[
                'idusuario' => $user->idusuario,
                'origem' => $user->ramal,
                'destino' => $destino
            ];
            $response = Http::post(config('native.url') . '/call', [
                'peer' => $user->ramal,
                'phone' => $destino
            ]);
            if (!$response->successful()) {
                return resposta(null, true, 'Falha ao solicitar chamada à Native!');
            } else {
                $retNative = $response->json();
                $chamada['idnative'] = @$retNative['callid'];
                $chamada['situacao'] = $retNative['status'];
                $chamada['mensagem'] = $retNative['message'];
                if ($retNative['success']) {
                    $chamada['dataini'] = date('Y-m-d H:i:s');
                    $chamada = Chamada::create($chamada);
                    return resposta($chamada, false, 'Chamada registrada!');
                } else {
                    return resposta($chamada, true, 'Falha ao relaizar chamada!');
                }
            }
        } else {
            return resposta(null, true, 'Usuário não possúi ramal cadastrado!');
        }
    }

    public function chamadaAtiva(Request $request) {
        $user = auth()->user();
        if ($user->ramal) {
            $response = Http::get(config('native.url') . "/activeCall/$user->ramal");
            if (!$response->successful()) {
                return resposta(null, true, 'Falha ao solicitar chamada ativa à Native!');
            } else {
                if ($retNative = $response->json()) {
                    $chamada = Chamada::updateOrCreate(['idnative' => @$response['uniqueid']], [
                        'idusuario' => $user->idusuario,
                        'origem' => $user->ramal,
                        'destino' => $response['phone'],
                        'situacao' => 'Calling'
                    ]);
                    //
                } else {
                    return resposta(null, false, 'Nenhuma chamada ativa!');
                }
            }
        } else {
            return resposta(null, true, 'Usuário não possúi ramal cadastrado!');
        }
    }
}
