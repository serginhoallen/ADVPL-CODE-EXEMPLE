<?php

namespace App\Http\Controllers\Resources;

use App\Models\Tarefa;
use App\Models\SAC\InteracaoSac;
use App\Models\SAC\ChamadoSac;
use Illuminate\Http\Request;
use DB;

class TarefaController extends ResourceController {
    protected $model = Tarefa::class;

    public function index(Request $request) {        
        $query = $this->applyParameters($request);    
        if ($request->get('abertas', false)) {
            $query->whereNull('data_fim'); 
        }  
        if ($request->get('encerradas', false)) {
            $query->whereNotNull('data_fim'); 
        }
        if ($setores = $request->get('setor', false)) {
            $query->whereHas('usuario.setor', function($q) use($setores) {
                if (is_array($setores)) {
                    $q->whereIn('id', $setores);
                } else {
                    $q->where('id', $setores);
                }
            });
        }  
        if ($tipos = $request->get('motivo', false)) {
            $query->whereHas('motivo', function($q) use($tipos) {
                $q->whereIn('id', $tipos);
            });
        }  

        $resource = $this->fireQuery($request, $query);  

        if (!$request->boolean('semdadosorigem')) {
            foreach ($resource as $tarefa) {
                switch($tarefa->tipo){
                    case 'SAC':
                        $tarefa->dadosOrigem = ChamadoSac::where('idsac', '=', $tarefa->idorigem)->with('usuario')->first();        
                    break;
                }            
            }
        }

        $resp =  resposta($resource->toArray());                        
        return $resp;
    }

    public function update(Request $request, $id) {
        try {
            DB::beginTransaction();
            if ($model = $this->model::find($id)) {
                $model->fill($request->all());
                if($request->get('concluir') == true){
                    $model->data_fim = date('Y-m-d H:i:s');                
                }
                $model->save();
                DB::commit();
                $model->load('chamadoSac');
                return resposta($model, false, 'Atualizado!');
            }
            DB::rollBack();
            return resposta($model, true, 'Erro ao atualizar!');
        } catch(\Exception $ex) {
            DB::rollBack();
            return resposta([], true, $ex->getMessage());
        }
    }

    public function store(Request $request) {
        $request->validate([
            'idorigem' => 'required_if:tipo,SAC',
            'descricao' => 'required',
            'tipo' => 'required',
            'idencaminhamento' => 'required_if:tipo,SAC'
        ]);
        try {
            DB::beginTransaction();
            $model = new $this->model;
            $model->idusuario = auth()->user()->idusuario;
            $model->fill($request->all());
            $model->data_ini = date('Y-m-d H:i:s');
            if ($model->save()) { 
                DB::commit();
                $model->load('chamadoSac');
                return resposta($model, false, 'Criado com sucesso', 201);
            } else {
                DB::rollBack();
                return resposta($model, true, 'Erro na criação'); 
            }
        } catch(\Exception $ex) {
            DB::rollBack();
            return resposta([], true, $ex->getMessage());
        }
    }
}
