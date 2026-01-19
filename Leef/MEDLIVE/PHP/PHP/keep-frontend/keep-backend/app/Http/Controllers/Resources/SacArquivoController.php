<?php

namespace App\Http\Controllers\Resources;


use App\Models\SAC\ArquivoSac;
use App\Models\SAC\InteracaoSac;
use Illuminate\Http\Request;
use Storage;

class SacArquivoController extends ResourceController {
    protected $model = ArquivoSac::class;
    
    public function store(Request $request) {        
        $request->validate([            
            'arquivos' => 'required|array',
            'arquivos.*' => 'file'
        ]);
        $interacao = InteracaoSac::where(['idsac' => $request->idsac])->latest('created_at')->first();
        foreach ($request->arquivos as $file) {
            $pasta = preg_replace("/[^A-Za-z0-9?!]/",'', $interacao->idsac);
            $pasta = "SAC_" . $pasta;
            $path = Storage::disk('anexos_sac')->putFileAs($pasta, $file, $file->getClientOriginalName());
            $this->model::create([
                'idinteracao' => $interacao->idinteracao,
                'idusuario' => auth()->user()->idusuario,                
                'path' => $path                
            ]);
        }
    }

    public function show($id, Request $request) {
        $file = $this->model::find($id);
        return Storage::disk('anexos_sac')->download($file->path);
    }

    public function destroy($id) {
        if ($model = $this->model::find($id)) {
            Storage::disk('anexos_sac')->delete($model->path);
            $model->delete();
            return resposta([], false, 'Registro apagado');
        }
        return resposta($model, true, 'Nenhum registro apagado');
    }
}
