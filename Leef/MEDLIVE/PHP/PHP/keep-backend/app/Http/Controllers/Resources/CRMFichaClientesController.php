<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;
use Illuminate\Validation\Rule;
use Storage;

use App\Models\FichaCliente;
use App\Models\Cobranca\Operador;
use App\Models\Cobranca\AnaliseCredito;
use App\Models\Protheus\SA1;
use App\Models\Datasus\Estabelecimento;

class CRMFichaClientesController extends ResourceController {
    protected $model = FichaCliente::class;

    public function index(Request $request) {
        $query = $this->applyParameters($request);
        if ($vendedor = $request->get('vendedor', false)) {
            $query->whereHas('usuario', function($q) use($vendedor) {
                $q->whereIn('vendedor', $vendedor);
            });
        }
        if ($checkout = $request->get('checkout', false)) {
            $query->whereNull('checkout');
        }
        if ($segmento = $request->get('segmento', false)) {
            if ($segmento == '000001') {
                $query->where('segmento', $segmento);
            } else {
                $query->where('segmento', '<>', '000001');
            }
        }
        $query->with('documentos');
        $resource = $this->fireQuery($request, $query);
        return resposta($resource->toArray());
    }

    public function pendentes() {
        $usuario = auth()->user()->load('permissions');
        $permissions = $usuario->permissions;
        $libercad = $permissions->where('name', 'fichacliente_libcad')->first();
        $libercom = $permissions->where('name', 'fichacliente_libcom')->first();
        $libertec = $permissions->where('name', 'fichacliente_libtec')->first();
        $liberfin = $permissions->where('name', 'fichacliente_libfin')->first();
        $liberfis = $permissions->where('name', 'fichacliente_libfis')->first();
        //Se nao tem nenhuma permissão
        if (!$libercad && !$libercom && !$liberfin && !$liberfis && !$libertec) {
            return resposta([], false, 'Consulta realizada');
        }
        $query = (new $this->model)->query();
        if ($libercad) $query->orWhereNull('liber_cadastro');
        if ($libercom) $query->orWhereNull('liber_comercial');
        if ($liberfin) $query->orWhereNull('liber_financeira');
        if ($libertec) $query->orWhereNull('liber_tecnica');
        if ($liberfis) $query->orWhereNull('liber_fiscal');

        $query->with('interacoes.usuario');
        $query->with('usuario');
        $query->with('documentos');
        $query->with('interacoes_prospect.usuario');
        $query->orderBy('prioridade');

        return resposta($query->get(), false, 'Consulta realizada');
    }

    public function store(Request $request) {
        $request->validate([
            'cnpjcpf' => [
                'required',
                'unique:protheus.SA1010,A1_CGC',
                Rule::unique('ficha_clientes', 'cnpjcpf')->where(function ($query) {
                    return $query->whereNull('deleted_at');
                })
            ],
            'documentos' => 'array',
            'documentos.*' => 'file'
        ]);
        $ficha = new FichaCliente;
        $ficha->fill($request->all());
        if ($ficha->save()) {
            if ($request->has('documentos')){
                foreach($request->documentos as $documento) {
                    $pasta = 'DOCUMENTOS_FICHA_CLIENTE/' . $ficha->idficha.'_'.$ficha->cnpjcpf.'_'.$ficha->razao_social;
                    $path = Storage::disk('ficha_cliente_doc')->putFileAs($pasta, $documento, $documento->getClientOriginalName());
                    $ficha->documentos()->create([
                        'nome' => $documento->getClientOriginalName(),
                        'path' => $path
                    ]);
                }
            }
            return resposta($ficha, false, 'Criado com sucesso', 201);
        } else {
            return resposta($ficha, true, 'Erro na criação'); 
        }
    }

    public function checkout(Request $request, $id) {
        if (!$ficha = FichaCliente::find($id)) {
            return resposta(null, true, 'Ficha não encontrada');
        }
        if (!$cliente = SA1::where(['A1_FILIAL' => '01', 'A1_COD' => $ficha->codigo_protheus, 'A1_LOJA' => substr($ficha->cnpjcpf, 10, 2)])->first()) {
            return resposta(null, true, 'Cliente da Ficha não encontrado!');
        }
        $operador = Operador::where('COB001_NOME_REDUZ', strtoupper(auth()->user()->username))->first();
        if ($operador) {
            AnaliseCredito::create([
                'COB009_CLIENTE' => $cliente->A1_COD,
                'COB009_LOJA' => $cliente->A1_LOJA,
                'COB009_NOME_CLIENTE' => $cliente->A1_NOME,
                'COB009_NOME_CLIENTE_RED' => $cliente->A1_NREDUZ,
                'COB001_ID' => $operador->COB001_ID, //Admin,
                'COB009_TEXTO' => $request->get('observacoes', 'CHECKOUT FINANCEIRO'),
                'COB009_TIPO' => 'C',
                'COB009_ATIVO' => 'S'
            ]);
            $ficha->checkout = true;
            $ficha->save();
            return resposta(null, false, 'Checkout registrado!');
        }
        return resposta(null, true, 'Operador não encontrado no Cobrança');
    }

    public function leitos(Request $request, $cnpj) {
        if (!$estabelecimento = Estabelecimento::where('cnpj', $cnpj)->first()) {
            return resposta(['qtd_sus' => 0, 'qtd_particular' => 0, 'qtd_total' => 0], 'Estabelecimento não encontrado no Datasus');
        }
        $qtd_sus = 0;
        $qtd_total = 0;
        foreach($estabelecimento->leitos as $leito) {
            $qtd_sus += $leito->qtd_sus;
            $qtd_total += $leito->qtd_existente;
        }
        return resposta([
            'qtd_sus' => $qtd_sus,
            'qtd_particular' => $qtd_total - $qtd_sus,
            'qtd_total' => $qtd_total
        ]);
    }

    public function ultimas(Request $request) {
        $usuario = auth()->user();
        $pendentes = FichaCliente::where('idusuario', $usuario->idusuario)->whereNull('codigo_protheus')->get();
        $ultimas = FichaCliente::where('idusuario', $usuario->idusuario)->whereNotNull('codigo_protheus')->take(5)->orderBy('updated_at', 'desc')->get();
        $resultados = $pendentes->union($ultimas);
        return resposta($resultados);
    }
}
