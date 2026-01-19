<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;

use App\Models\ContratoArquivo;
use App\Models\Protheus\CN9;
use Storage;

class ContratoArquivoController extends ResourceController {
    protected $model = ContratoArquivo::class;

    public function store(Request $request) {
        $request->validate([
            'contrato' => 'required|integer|exists:protheus.CN9010,R_E_C_N_O_',
            'arquivos' => 'required|array',
            'arquivos.*' => 'file'
        ]);
        $contrato = CN9::find($request->contrato);
        foreach ($request->arquivos as $file) {
            $pasta = preg_replace("/[^A-Za-z0-9?!]/",'', $contrato->CN9_NUMERO);
            $path = Storage::disk('contratos')->putFileAs($pasta, $file, $file->getClientOriginalName());
            $this->model::create([
                'recno_cn9' => $contrato->R_E_C_N_O_,
                'idusuario' => auth()->user()->idusuario,
                'nome' => $request->get('nome', $file->getClientOriginalName()),
                'path' => $path,
                'tags' => $request->tags,
                'validade' => $request->get('validade')
            ]);
        }
    }

    public function show($id, Request $request) {
        $file = $this->model::find($id);
        return Storage::disk('contratos')->download($file->path);
    }

    public function destroy($id) {
        if ($model = $this->model::find($id)) {
            Storage::disk('contratos')->delete($model->path);
            $model->delete();
            return resposta([], false, 'Registro apagado');
        }
        return resposta($model, true, 'Nenhum registro apagado');
    }
}
