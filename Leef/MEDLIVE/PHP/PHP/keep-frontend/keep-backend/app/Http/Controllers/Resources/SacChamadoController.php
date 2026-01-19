<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;
use DB;

use App\Models\SAC\ChamadoSac;
use App\Models\SAC\ItemChamadoSac;
use App\Models\SAC\InteracaoSac;
use App\Models\Protheus\SU5;
use App\Models\Protheus\SA1;
use App\Models\Tarefa;

class SacChamadoController extends ResourceController {
    protected $model = ChamadoSac::class;

    public function index(Request $request) {        
        $query = $this->applyParameters($request);     
        
        if($request->get("status")){
            $status = explode(',', $request->get("status"));
            $query = $query->where(function($q) use ($status){
                foreach ($status as $st) {
                    $q->orWhere("status", "like", "%$st%");
                }            
            });                    
        }
        $resource = $this->fireQuery($request, $query);                
        $resp =  resposta($resource->toArray());                        
        return $resp;
    }

    public function store(Request $request) {
        $request->validate([
            'relato' => 'required',
            'contato' => 'required',
            'contato.codigo' => 'required',
            'contato.loja' => 'required',
            'recno_su5' => 'exists:protheus.SU5010,R_E_C_N_O_'
        ]);
        try {
            DB::beginTransaction();
            $contato = $request->contato;
            if (!$request->get('recno_su5', false)) {
                $request['recno_su5'] = SU5::criarContato($contato['nome'], $contato['telefone'], $contato['email'], 'SA1', $contato['codigo'], $contato['setor'], $contato['cargo'], $contato['loja']);
            } else {
                SU5::find($request->recno_su5)->update([
                    'U5_FONE' => $contato['telefone'],
                    'U5_SETOR' => $contato['setor'],
                    'U5_EMAIL' => $contato['email'],
                    'U5_NOMEF' => $contato['cargo']
                ]);
            }

            $chamado = new $this->model;
            $chamado->fill($request->all());
            if (!$chamado->save()) {
                throw new \Exception('Erro na criação');
            }
            //Inclui os itens do chamado
            foreach ($request->produtos as $item) {
                ItemChamadoSac::create([
                    'idsac' => $chamado->idsac,
                    'recno_sb1' => $item['recno'],
                    'cod_produto' => $item['cod'],
                    'quantidade' => intval($item['qtd']),
                    'vlr_unit' => floatval($item['vlrunit']),
                    'vlr_total' => floatval($item['vlrtotal'])
                ]);
            }
            //
            DB::commit();
            return resposta($chamado, false, 'Criado com sucesso', 201);
        } catch (\Exception $ex) {
            DB::rollBack();
            return resposta(null, true, 'Erro na criação', 402); 
        }
    }


    public function update(Request $request, $id) {
        return DB::transaction(function() use($request, $id) {
            if ($model = $this->model::find($id)) {
                $model->fill($request->except(['status']));
                $model->save();
    
                //Ajusta os itens do chamado
                ItemChamadoSac::where('idsac', $model->idsac)->forceDelete();
                foreach ($request->get('itens', []) as $item) { 
                    ItemChamadoSac::create([
                        'idsac' => $model->idsac,
                        'recno_sb1' => $item['recno'],
                        'cod_produto' => $item['cod'],
                        'quantidade' => intval($item['qtd']),
                        'vlr_unit' => floatval($item['vlrunit']),
                        'vlr_total' => floatval($item['vlrtotal'])
                    ]);
                }
                return resposta($model, false, 'Atualizado!');
            }
            return resposta($model, true, 'Não atualizado');
        });
    }

    public function encerrar(Request $request, $id) {
        if ($chamado = ChamadoSac::find($id)) {
            $tarefasPendentes = Tarefa::where('idorigem', $chamado->idsac)->whereNull('data_fim')->get();
            if ($tarefasPendentes->count() > 0) {
                $tarefasPendentes->load('usuario');
                return resposta(['pendencias' => $tarefasPendentes], true, 'Chamado não pode ser encerrado pois possui tarefas pendentes.');
            } else {
                InteracaoSac::create(['idusuario' => auth()->user()->idusuario, 'idsac' => $chamado->idsac, 'descricao' => 'Solicitação finalizada', 'tipo' => 'Encerramento']);
                $chamado->status = 'Encerrado';
                $chamado->data_encerramento = date('Y-m-d H:i:s');
                $chamado->save();
                return resposta(null, false, 'Chamado finalizado!');
            }
        } else {
            return resposta(null, true, 'Chamado não encontrado!');
        }
    }

    public function reabrir(Request $request, $id) {
        if ($chamado = ChamadoSac::find($id)) {
            if ($chamado->status != 'Encerrado') {
                return resposta(null, true, 'Chamado não pode ser reaberto pois não está encerrado.');
            } else {
                InteracaoSac::create(['idusuario' => auth()->user()->idusuario, 'idsac' => $chamado->idsac, 'descricao' => 'Solicitação reaberta', 'tipo' => 'Reabertura']);
                $chamado->status = 'Aberto';
                $chamado->data_reabertura = date('Y-m-d H:i:s');
                $chamado->save();
            }
        }
    }
}
