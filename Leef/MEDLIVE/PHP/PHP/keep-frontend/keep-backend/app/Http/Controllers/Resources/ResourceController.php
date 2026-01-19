<?php

namespace App\Http\Controllers\Resources;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use DB;

class ResourceController extends Controller
{
    /**
     * Model controlado
     * Illuminate\Database\Eloquent\Model;
     * */
    protected $model;
    protected $is_view = false;
    protected $colunas = [];

    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index(Request $request) {
        $query = $this->applyParameters($request);
        $resource = $this->fireQuery($request, $query);
        return resposta($resource->toArray());
    }

    /**
     * Store a newly created resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return \Illuminate\Http\Response
     */
    public function store(Request $request) {
        $model = new $this->model;
        $model->fill($request->all());
        if ($model->save()) {
            return resposta($model, false, 'Criado com sucesso', 201);
        } else {
            return resposta($model, true, 'Erro na criação'); 
        }
    }

    /**
     * Display the specified resource.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function show($id, Request $request) {
        $colunas = explode(',', $request->get('colunas', '*'));
        $dados = $this->model::find($id, $colunas);
        if ($dados) {
            if ($with = $request->get('with')){
                if (json_decode($with)) {
                    foreach(json_decode($with) as $w) {
                        $dados->load($w);
                    }
                } else {
                    $dados->load($request->get('with'));
                }
            } 
        }
        return resposta($dados, false, 'Consulta realizada!');
    }

    /**
     * Update the specified resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function update(Request $request, $id) {
        if ($model = $this->model::find($id)) {
            $model->fill($request->all());
            $model->save();
            return resposta($model, false, 'Atualizado!');
        }
        return resposta($model, true, 'Não atualizado');
    }

    /**
     * Remove the specified resource from storage.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function destroy($id) {
        if ($model = $this->model::find($id)) {
            $model->delete();
            return resposta([], false, 'Registro apagado');
        }
        return resposta($model, true, 'Nenhum registro apagado');
    }


    public function applyFilter(&$query, array $filtro, string $clausula = 'and') {
        $attributos = $this->is_view ? $this->colunas : array_merge($query->getModel()->getFillable(), $query->getModel()->getGuarded());
        $filtros = $this->is_view ? [] : $query->getModel()->getFiltros();
        $scopeFilters = $this->is_view ? [] : $query->getModel()->getScopeFiltros();
        $operacoes = ['=','<>','>','<','>=','<=','contains','notcontains','startswith','endswith','in'];
        $operadores = ['and','or'];
        $aux = [];
        foreach ($filtro as $parte) {
            if (is_array($parte)) {
                $this->applyFilter($query, $parte, $clausula);
            } elseif (in_array($parte, $attributos, true) || in_array($parte, $filtros, true) || array_key_exists($parte, $scopeFilters)) {
                $aux['campo'] = $parte;
            } elseif (in_array($parte, $operacoes, true)) {
                if (!$this->is_view) {
                    if ($aux['campo'] == $query->getModel()->getKeyName()) {
                        $aux['op'] = '=';
                    } else {
                        $aux['op'] = $parte;
                    }
                } else {
                    $aux['op'] = $parte;
                }
            } elseif (in_array($parte, $operadores, true)) {
                $clausula = $parte;
            } else {
                $aux['valor'] = $parte;
            }
        }
        if (@$aux['campo'] && @$aux['op'] && $aux['valor'] !== null) {
            $fn = ($clausula == 'and' ? '' : 'Or').'Where';
            if (array_key_exists($aux['campo'], $scopeFilters)) {
                self::addClausula($query, $aux['campo'], $aux['op'], $aux['valor'], $scopeFilters[$aux['campo']]);
            } else if (in_array($aux['campo'], $filtros)) {
                $novoCampo = explode('.', $aux['campo']);
                $campo = end($novoCampo);
                array_pop($novoCampo);
                $relacionamento = implode('.', $novoCampo);
                $query->whereHas($relacionamento, function($q) use($aux, $campo) {
                    self::addClausula($q, $campo, $aux['op'], $aux['valor']);
                });
            } else {
                $query->$fn(function($q) use($aux){
                    self::addClausula($q, $aux['campo'], $aux['op'], $aux['valor']);
                });
            }
        }
    }

    public function applyParameters(Request $request, $q = null) {
        try {
            $query = $q ?? (new $this->model)->query();
            if ($with = $request->get('with')){
                if (json_decode($with)) {
                    foreach(json_decode($with) as $w) {
                        $query->with($w);
                    }
                } else {
                    $query->with($request->get('with'));
                }
            }
            if ($request->get('colunas')) {
                $colunas = collect(explode(',', $request->get('colunas', '*')));
                $table = $query->getQuery()->from;
                $colunas->transform(function($c) use ($table){
                    return $table . '.' . $c;
                });
                $query->select($colunas->toArray());
            } else {
                $table = property_exists( $query , "from" ) ? $query->from : $query->getQuery()->from;
                $query->selectRaw($table . '.*');
            }
            //custom:funcao1:param,funcao2:param|param2
            if ($request->get('custom')) {
                $customs = explode(',', $request->get('custom', ''));
                foreach ($customs as $func) {
                    $parte = explode(':', $func);
                    if (@$parte[1]) {
                        $query->{$parte[0]}(explode('|', $parte[1]));
                    } else {
                        $query->{$parte[0]}();
                    }
                    
                }
            }
            if ($request->get('filtro')){
                $this->applyFilter($query, json_decode($request->get('filtro')));
            }
            if ($request->get('order')) {
                $ord = explode('|', $request->get('order'));
                $direction = @$ord[1] =='desc' ? 'desc' : 'asc';
                $fieldF = explode('.', $ord[0]);
                $relation = count($fieldF) == 2 ? $fieldF[0] : null;
                $field = count($fieldF) == 2 ? $fieldF[1] : $fieldF[0];

                if ($relation) {
                    $query->{'order'.$relation}($field, $direction);
                } else {
                    $query->orderBy($field, $direction);
                }
            }

            if ($request->get('search')) {
                $query->search($request->get('search'));
            }
            return $query;
        } catch (Exception $ex) {
            return resposta(null, true, $ex->getMessage());
        }
    }

    public function fireQuery($request, $query){
        if ($request->get('page')){
            $resource = $query->paginate($request->get('perpage', 30));
        } else {
            $resource = $query->get();
            if ($request->get('groupby')) {
                $resource = $resource->groupBy($request->get('groupby'));
            }
        }
        return $resource;
    }

    public static function addClausula(&$query, $campo, $op, $valor, $scopeFunction = null) {
        $is_date = strtotime($valor); 
        $clausulaCampo = $is_date || !in_array($op, ['contains','notcontains','startswith','endswith']) ? $campo : DB::raw("UPPER($campo)");
        $clausulaValor = $valor;
        if (is_string($valor) && !$is_date && !is_numeric($valor)) {
            $clausulaValor = strtoupper($clausulaValor);
        }
        if ($scopeFunction) {
            switch ($op) {
                case 'contains': $clausulaValor = '%'.$clausulaValor.'%'; $op = 'like'; break;
                case 'notcontains': $clausulaValor = '%'.$clausulaValor.'%'; $op = 'not like'; break;
                case 'startswith': $clausulaValor .= '%'; $op = 'like'; break;
                case 'endswith': $clausulaValor = $clausulaValor.'%'; $op = 'like'; break; 
                case 'in': $clausulaValor = explode(',',$clausulaValor); $op = 'in'; break;                
                default: $op; break; 
            }
            $query->$scopeFunction($clausulaValor, $op);
        } else {
            switch ($op) {
                case 'contains': $query->where($clausulaCampo, 'like', '%'.$clausulaValor.'%'); break;
                case 'notcontains': $query->where($clausulaCampo, 'not like', '%'.$clausulaValor.'%'); break;
                case 'startswith': $query->where($clausulaCampo, 'like', $clausulaValor.'%'); break;
                case 'endswith': $query->where($clausulaCampo, 'like', '%'. $clausulaValor); break;
                case 'in': $query->whereIn($clausulaCampo, explode(',',$clausulaValor)); break;
                default: $query->where($clausulaCampo, $op, $clausulaValor); break;
            }
        }
    }
}
