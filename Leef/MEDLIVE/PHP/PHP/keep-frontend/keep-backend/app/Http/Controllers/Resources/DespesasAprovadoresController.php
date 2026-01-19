<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;
use App\Models\Despesas;
use App\Models\DespesasAprovadores;
use Storage;
use DB;

class DespesasAprovadoresController extends ResourceController {
    protected $model = DespesasAprovadores::class;

    public function delete(Request $request) {
        if ($model = $this->model::where(["id"=>$request->get("id")])) {
            $model->delete();
            return resposta([], false, 'Registro apagado');
        }
        return resposta($model, true, 'Nenhum registro apagado');
    }

    public function alterastatus(Request $request) {
        try {
            if ($model = $this->model::where(["iddespesa"=>$request->iddespesa, "idusuario"=>$request->idusuario])->first()) {
                DB::beginTransaction();
                    $model->status = $request->status;
                    $model->observacao = $request->observacao;
                    $model->save();
                    $msg = 'Aprovado';
                    
                    if ($despesa = Despesas::where(["iddespesa"=>$request->iddespesa])->first()) {
                 //       $msg .= ' - achou Despesa';
                        if ($request->has('anexos')){
              //              $msg .= ' - tem anexos';
                            foreach($request->anexos as $documento) {
                                $pasta = 'DOCUMENTOS_DESPESAS/' . $request->iddespesa;
                                $path = Storage::disk('despesas_doc')->putFileAs($pasta, $documento, $documento->getClientOriginalName());
                                $pathsav = Storage::disk('despesas_doc')->url($path);
                                $despesa->anexos()->create([
                                    'descricao' => $documento->getClientOriginalName(),
                                    'path' => $pathsav,
                                    'iddespesa' => $request->iddespesa
                                ]);
                            }
                        }
                    }
                    DB::commit();
                    return resposta([], false, $msg);
                //$model->delete();
            }
            DB::rollBack();
            return resposta($model, true, 'Nenhum registro alterado');
        }
        catch(\Exception $ex) {
            DB::rollBack();
            return resposta([], true, $ex->getMessage());
        }
    }

}
