<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;
use DB;
use Storage;

use App\Models\TarefaTI;
use App\Models\Tarefa;
use App\Models\TarefaArquivo;
use App\Models\Parametro;
use App\Models\TarefaInteracao;

class TarefaTIController extends ResourceController {
    protected $model = TarefaTI::class;

    public function index(Request $request) {
        $query = $this->applyParameters($request);

        if (boolval($request->boolean('abertas'))) {
            $query->whereHas('tarefa', function($q) {
                $q->whereNull('data_fim');
            });
            $query->where('idstatus', '<>', Parametro::getParametro('idstatus_tarefati_cancelado'));
        }

        if ($request->boolean('semresponsavel', false)) {
            $query->whereNull('idresponsavel');
        }

        if ($request->boolean('setor')) {
            $query->where('idsetor', auth()->user()->idsetor);
        }

        if ($request->boolean('apenasdesenv')) {
            $query->whereIn('idsubcategoria', [168, 169, 171]);
        }

        if ($request->boolean('minhas')) {
            $ti = Parametro::getParametro('idsetor_ti');
            if ($ti == auth()->user()->idsetor) {
                $query->where('idresponsavel', auth()->user()->idusuario);
            } else {
                $query->whereHas('tarefa', function($q) {
                    $q->where('idusuario', auth()->user()->idusuario);
                });
            }
        }

        if ($request->boolean('naoaprovadas')) {
            $query->whereHas('tarefa', function($q) {
                $q->where('idusuario', auth()->user()->idusuario);
                $q->whereNotNull('data_fim');
            });
            $query->with('tarefa.interacoes');
            $query->whereNull('aprovacao');
            $query->where('idorigem', Parametro::getParametro('idorigem_tarefati_chamado'));
        }

        $resource = $this->fireQuery($request, $query);
        return resposta($resource->toArray());
    }

    public function store(Request $request) {
        $request->validate([
            'descricao' => 'required',
            'assunto' => 'required',
        ]);

        return DB::transaction(function() use($request){
            $tarefa = Tarefa::create([
                'idusuario' => $request->get('idusuario', auth()->user()->idusuario),
                'descricao' => $request->descricao,
                'data_ini' => date('Y-m-d H:i:s'),
                'tipo' => 'TI'
            ]);

            TarefaInteracao::create([ 'idtarefa' => $tarefa->idtarefa, 'descricao' => 'Abertura do Chamado', 'idusuario' => auth()->user()->idusuario ]);

            if ($tarefa) {
                //Anexa arquivos
                if ($request->has('arquivos')) {
                    foreach ($request->arquivos as $file) {
                        $path = Storage::disk('arq_tarefas')->putFileAs(strval($tarefa->idtarefa), $file, $file->getClientOriginalName());
                        TarefaArquivo::create([
                            'name' => $file->getClientOriginalName(),
                            'url' => Storage::disk('arq_tarefas')->url($path),
                            'idtarefa' => $tarefa->idtarefa
                        ]);
                    }
                }
                //
                //Cria TarefaTI
                $model = new TarefaTI;
                $model->fill($request->all());
                $model->idtarefa = $tarefa->idtarefa;
                $model->sequencia = TarefaTI::max('sequencia') + 1;

                if ($request->boolean('chamado')) {
                    $model->idorigem = Parametro::getParametro('idorigem_tarefati_chamado');
                    $model->idsetor = auth()->user()->idsetor;
                }

                if (!$model->idstatus) {
                    $parametro = Parametro::where('parametro', 'idstatus_tarefati_aberta')->first();
                    $model->idstatus = $parametro->valor;
                }
                
                if ($model->save()) {
                    return resposta($model, false, 'Criado com sucesso', 201);
                } else {
                    return resposta($model, true, 'Erro na criação'); 
                }
            } else {
                throw new \Exception('Tarefa não pode ser criada');
            }
        });
    }

    public function update(Request $request, $id) {
        if ($model = $this->model::find($id)) {
            $model->fill($request->all());
            $model->save();

            Tarefa::where('idtarefa', $request->idtarefa)->update([
                'descricao' => $request->descricao,
                'idusuario' => $request->get('idusuario', auth()->user()->idusuario),
            ]);

            return resposta($model, false, 'Atualizado!');
        }
        return resposta($model, true, 'Não atualizado');
    }

    public function atualizaSequencia(Request $request) {
        $request->validate([
            'tarefas' => 'required|array'
        ]);
        foreach ($request->tarefas as $index => $tarefa) {
            $t = TarefaTI::find($tarefa['id']);
            $t->update(['sequencia' => ++$index]);
        }
        return resposta([], false, 'Sequencia atualizada!');
    }

    public function finalizar(Request $request) {
        $request->validate([
            'interacao' => 'required',
            'idtarefa' => 'required|exists:tarefas_ti,id',
            'esforco' => 'required'
        ]);
        
        return DB::transaction(function() use($request) {
            $tarefa_ti = TarefaTI::find($request->idtarefa);

            TarefaInteracao::create([ 
                'idtarefa' => $tarefa_ti->tarefa->idtarefa, 
                'descricao' => $request->interacao, 
                'idusuario' => auth()->user()->idusuario,
                'esforco' => $request->esforco 
            ]);

            $parametro = Parametro::where('parametro', 'idstatus_tarefati_finalizada')->first();

            if ($parametro) {
                $tarefa_ti->idstatus = $parametro->valor;
                $tarefa_ti->esforco = floatval($tarefa_ti->esforco) + floatval($request->esforco);
                $tarefa_ti->save();
            }

            $tarefa_ti->tarefa->update(['data_fim' => $request->get('datafim', date('Y-m-d H:i:s'))]);

            //Ajusta ordenação
            foreach (TarefaTI::whereHas('tarefa', function($q) { $q->whereNull('data_fim'); })->where('idresponsavel', $tarefa_ti->idresponsavel)->cursor() as $index => $t) {
                $t->update(['sequencia' => ++$index]);
            }

            return resposta($tarefa_ti, false, 'Tarefa finalizada');
        });

    }

    public function anexar(Request $request) {
        $request->validate([
            'idtarefa' => 'required|exists:tarefas_ti,id',
            'arquivos' => 'required|array'
        ]);

        $tarefati = TarefaTI::find($request->idtarefa);
        
        $inserted = [];
        foreach ($request->arquivos as $file) {
            $path = Storage::disk('arq_tarefas')->putFileAs(strval($tarefati->idtarefa), $file, $file->getClientOriginalName());
            array_push($inserted, TarefaArquivo::create([
                'name' => $file->getClientOriginalName(),
                'url' => Storage::disk('arq_tarefas')->url($path),
                'idtarefa' => $tarefati->idtarefa
            ]));
        }

        return resposta($inserted);
    }

    public function deleteAnexo(Request $request, $id) {
        return resposta(TarefaArquivo::find($id)->delete());
    }

    public function executar(Request $request) {
        $request->validate([
            'idtarefa' => 'required|exists:tarefas_ti,id'
        ]);

        return DB::transaction(function() use($request) {
            $tarefa_ti = TarefaTI::find($request->idtarefa);

            TarefaInteracao::create([ 'idtarefa' => $tarefa_ti->tarefa->idtarefa, 'descricao' => 'Iniciada a Execução', 'idusuario' => auth()->user()->idusuario ]);

            $parametro = Parametro::where('parametro', 'idstatus_tarefati_executando')->first();

            if ($parametro) {
                $tarefa_ti->idstatus = $parametro->valor;
                $tarefa_ti->save();
            }

            return resposta($tarefa_ti, false, 'Tarefa Atualizada');
        });
    } 

    public function parar(Request $request) {
        $request->validate([
            'idtarefa' => 'required|exists:tarefas_ti,id',
            'interacao' => 'required',
            'esforco' => 'required'
        ]);

        return DB::transaction(function() use($request) {
            $tarefa_ti = TarefaTI::find($request->idtarefa);

            TarefaInteracao::create([ 
                'idtarefa' => $tarefa_ti->tarefa->idtarefa, 
                'descricao' => $request->interacao, 
                'idusuario' => auth()->user()->idusuario,
                'esforco' => $request->esforco
            ]);

            $parametro = Parametro::where('parametro', 'idstatus_tarefati_parado')->first();

            if ($parametro) {
                $tarefa_ti->idstatus = $parametro->valor;
                $tarefa_ti->esforco = floatval($tarefa_ti->esforco) + floatval($request->esforco);
                $tarefa_ti->save();
            }

            return resposta($tarefa_ti, false, 'Tarefa atualizada');
        });
    }


    public function aprovar(Request $request) {
        $request->validate([
            'idtarefa' => 'required|exists:tarefas_ti,id',
            'avaliacao' => 'required'
        ]);

        return DB::transaction(function() use($request) {
            $tarefa_ti = TarefaTI::find($request->idtarefa);
            $tarefa_ti->avaliacao = $request->avaliacao;
            $tarefa_ti->aprovacao = date('Y-m-d H:i:s');
            $tarefa_ti->save();

            if ($request->get('feedback', null)) {
                TarefaInteracao::create([ 'idtarefa' => $tarefa_ti->tarefa->idtarefa, 'descricao' => 'Feedback do Usuário: ' . $request->feedback, 'idusuario' => auth()->user()->idusuario ]);
            }

            return resposta($tarefa_ti);
        });
    }

    public function recusar(Request $request) {
        $request->validate([
            'idtarefa' => 'required|exists:tarefas_ti,id',
            'feedback' => 'required'
        ]);

        return DB::transaction(function() use($request) {
            $tarefa_ti = TarefaTI::find($request->idtarefa);
            $tarefa_ti->idstatus = Parametro::getParametro('idstatus_tarefati_reaberta');
            $tarefa_ti->save();

            $tarefa = $tarefa_ti->tarefa;
            $tarefa->data_fim = null;
            $tarefa->save();

            TarefaInteracao::create([ 'idtarefa' => $tarefa_ti->tarefa->idtarefa, 'descricao' => 'Reabertura pelo usuário: ' . $request->feedback, 'idusuario' => auth()->user()->idusuario ]);

            return resposta($tarefa_ti);
        });
    }


    public function cancelar(Request $request) {
        $request->validate([
            'interacao' => 'required',
            'idtarefa' => 'required|exists:tarefas_ti,id'
        ]);
        
        return DB::transaction(function() use($request) {
            $tarefa_ti = TarefaTI::find($request->idtarefa);

            TarefaInteracao::create([ 'idtarefa' => $tarefa_ti->tarefa->idtarefa, 'descricao' => $request->interacao, 'idusuario' => auth()->user()->idusuario ]);

            $tarefa_ti->tarefa->delete();
            $tarefa_ti->delete();

            return resposta($tarefa_ti, false, 'Tarefa finalizada');
        });

    }
}