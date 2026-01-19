<?php

namespace App\Http\Controllers\Resources;

use App\Models\Despesas;
use App\Models\DespesasAnexos;
use App\Models\DespesasAprovadores;
use Illuminate\Http\Request;
use Storage;
use PDF;

class DespesasController extends ResourceController {
    protected $model = Despesas::class;

    public function index(Request $request) {
        $query = $this->applyParameters($request);
        $query->with('aprovadores');
        $query->with('anexos');

        if($request->get("status")){
            $status = explode(',', $request->get("status"));
            $query = $query->where(function($q) use ($status){
                foreach ($status as $st) {
                    $q->orWhere("status", "=", "%$st%");
                }
            });
        }

        if($request->get("aprovadores")){
            foreach($request->get("aprovadores") as $aprovs) {
                $query->whereHas('aprovadores', function($q) use($aprovs, $request) {

                    if ($request->get("aprovadores_status") >= 0)  
                      $q->where('status', $request->get("aprovadores_status"));
//              $q->whereNull('deleted_at');                    
                    if (is_array($aprovs)) {
                        $q->whereIn('idusuario', $aprovs);
                    } else {
                        $q->where('idusuario', $aprovs);
                    }
                });
            }
        }
        $query->orderBy('iddespesa', 'desc');
        $resource = $this->fireQuery($request, $query);

        $resp =  resposta($resource->toArray());
        return $resp;
    }

    public function store(Request $request) {
        $request->validate([
            'descricao' => [
                'required'
            ],
            'valor' => [
                'required'
            ],
            'aprovadores' => 'array',
            'anexos' => 'array',
            'anexos.*' => 'file'
        ]);
        $despesa = new Despesas;
        $despesa->idusuario = auth()->user()->idusuario;
        $despesa->fill($request->all());
        if ($despesa->save()) {
            if ($request->has('anexos')){
                foreach($request->anexos as $documento) {
                    $pasta = 'DOCUMENTOS_DESPESAS/' . $despesa->iddespesa;
                    $path = Storage::disk('despesas_doc')->putFileAs($pasta, $documento, $documento->getClientOriginalName());
                    $pathsav = Storage::disk('despesas_doc')->url($path);
                    $despesa->anexos()->create([
                        'descricao' => $documento->getClientOriginalName(),
                        'path' => $pathsav,
                        'iddespesa' => $despesa->iddespesa
                    ]);
                }
            }
            if ($request->has('aprovadores')){
                foreach($request->aprovadores as $aprovador) {
                    $despesa->aprovadores()->create([
                        'idusuario' => $aprovador['idusuario'],
                        'status' => $aprovador['status'],
                        'iddespesa' => $despesa->iddespesa
                    ]);
                }
            }
            return resposta($despesa, false, 'Criado com sucesso', 201);
        } else {
            return resposta($despesa, true, 'Erro na criação');
        }
    }

    public function update(Request $request, $id) {
        try {
            $despesa = new Despesas;
            $despesa->idusuario = auth()->user()->idusuario;
            if ($despesa = $this->model::find($id)) {
                $despesa->fill($request->all());
                if ($despesa->save()) {
                    if ($request->has('anexos')){
                        foreach($request->anexos as $documento) {
                            $pasta = 'DOCUMENTOS_DESPESAS/' . $despesa->iddespesa;
                            $path = Storage::disk('despesas_doc')->putFileAs($pasta, $documento, $documento->getClientOriginalName());
                            $pathsav = Storage::disk('despesas_doc')->url($path);
                            $despesa->anexos()->create([
                                'descricao' => $documento->getClientOriginalName(),
                                'path' => $pathsav,
                                'iddespesa' => $despesa->iddespesa
                            ]);
                        }
                    }
                    if ($request->has('aprovadores')){
                        foreach($request->aprovadores as $aprovador) {
                            $aprova = DespesasAprovadores::where(["idusuario"=>$aprovador['idusuario'], "iddespesa"=>$despesa->iddespesa])->first();
                            if (empty($aprova)) {
                                $despesa->aprovadores()->create([
                                    'idusuario' => $aprovador['idusuario'],
                                    'status' => $aprovador['status'],
                                    'iddespesa' => $despesa->iddespesa
                                ]);
                            }
                        }
                    }
                    return resposta($despesa, false, 'Atualizado com sucesso', 201);
                } else {
                    return resposta($despesa, true, 'Erro ao atualizar!');
                }


            }
            return resposta($despesa, true, 'Erro ao atualizar!');
        }
        catch(\Exception $ex) {
            return resposta([], true, $ex->getMessage());
        }
    }

    public function delete(Request $request) {
        if ($model = $this->model::where(["iddespesa"=>$request->get("iddespesa")])) {
            $model->delete();
            return resposta([], false, 'Registro apagado');
        }
        return resposta($model, true, 'Nenhum registro apagado');
    }

    public function imprimir($id) {
        $despesa = $this->model::find($id);
        $despesa->with('aprovadores');
        $pdf = PDF::loadView('pdf.despesa', ['despesa' => $despesa]);
        return $pdf->download('despesa.pdf');
    }

}
