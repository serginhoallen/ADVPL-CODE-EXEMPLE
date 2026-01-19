<?php

namespace App\Http\Controllers\Resources;

use App\Models\UsuarioLembrete;

use Illuminate\Http\Request;
use Carbon\Carbon;

class LembretesController extends ResourceController {
    protected $model = UsuarioLembrete::class;

    public function store(Request $request) {
        $request->validate([
            'agendado_para' => 'required|date',
            'lembrete' => 'required'
        ]);
        $body = $request->all();
        $body['idusuario'] = auth()->user()->idusuario;
        //Subtrai 30 minutos do horário solicitado
        $body['agendado_para'] = Carbon::create($request->get('agendado_para'))->subMinutes(30)->format('Y-m-d H:i:s');
        $model = $this->model::create($body);
        return resposta($model, false, 'Inserido com sucesso!');
    }
}
