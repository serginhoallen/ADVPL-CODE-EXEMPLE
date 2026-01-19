<?php

namespace App\Http\Controllers\Pages;

use Illuminate\Http\Request;
use DB;

use App\Models\IA\SituacaoClienteMes;
use App\Models\IA\InteracaoCliente;
use App\Models\Parametro;
use App\Models\CRM\NucleoVendedor;

class GestaoCarteiraController extends PageController {
    public function informacoes(Request $request) {
        if ($request->filled('nucleo')) {
            $v = NucleoVendedor::where('idnucleo', $request->nucleo);
            $vendedores = $v->pluck('codigo_protheus')->toArray();
        } else if ($request->filled('vendedor')) { 
            $vendedores = [$request->vendedor];
        } else {
            $vendedores = auth()->user()->vendedor;
        }
        $situacoes = SituacaoClienteMes::where('ano', date('Y'))->where('mes', date('m'))
            ->doVendedor($vendedores)
            ->get()
            ->groupBy('situacao');
        $media = SituacaoClienteMes::montaTabela($vendedores)->get()->avg('PERC_FATURAMENTO');
        return resposta([
            'ativos' => count(@$situacoes['Ativo'] ?? []),
            'inativando' => count(@$situacoes['Inativando'] ?? []),
            'inativos' => count(@$situacoes['Inativo'] ?? []),
            'cadastrados' => count(@$situacoes['Cadastrado'] ?? []),
            'mediafat' => $media
        ], false, 'Consulta realizada com sucesso!');
    }

    public function clientesInativando(Request $request) {
        if (!auth()->user()->vendedor) {
            return resposta([], true, 'Usuário não é vendedor.');
        }
        $situacoes = SituacaoClienteMes::where('ano', date('Y'))->where('mes', date('m'))
            ->doVendedor(auth()->user()->vendedor)
            ->whereBetween('dias_sem_compra', [45, 60])
            ->where('situacao', 'Inativando')
            ->select('ia_situacao_clientes_mes.*', 'A1_COD', 'A1_LOJA', 'A1_TEL', 'A1_CONTATO', DB::raw('RTRIM(A1_NOME) AS A1_NOME'), DB::raw('60 - dias_sem_compra AS dias_restantes'))
            ->addSelect(DB::raw("(select top 1 created_at from ia_clientes_interacoes where ia_clientes_interacoes.idcliente = ia_situacao_clientes_mes.idcliente and ia_clientes_interacoes.deleted_at is null and acao = 'I' order by idinteracao desc) as ultima_interacao"))
            ->with('interacoes')
            ->orderBy('dias_restantes')
            ->get();
        return resposta($situacoes);
    }

    public function verificaBloqueio(Request $request) {
        if (Parametro::where(['parametro' => 'bloq_cliente_inativo', 'valor' => 'S'])->first()) {
            $situacoes = SituacaoClienteMes::where('ano', date('Y'))->where('mes', date('m'))
                ->doVendedor(auth()->user()->vendedor)
                ->where('situacao', 'Inativo')
                ->select('ia_situacao_clientes_mes.*', 'A1_COD', 'A1_LOJA', DB::raw('RTRIM(A1_NOME) AS A1_NOME'), DB::raw('60 - dias_sem_compra AS dias_restantes'))
                ->where('bloqueado', true)->get();
            return resposta($situacoes);
        } else {
            return resposta([], false, 'Sistema com bloqueio  desativado!');
        }
    }

    public function justificar(Request $request) {
        $request->validate([
            'id' => 'required',
            'justificativa' => 'required'
        ]);
        $situacao = SituacaoClienteMes::find($request->id);
        if ($situacao) {
            $interacao = InteracaoCliente::create([
                'idcliente' => $situacao->idcliente,
                'descricao' => $request->justificativa,
                'acao' => 'J',
                'status' => 'A'
            ]);
            if ($interacao) {
                $situacao->bloqueado = false;
                $situacao->save();
            }
            return resposta($interacao);
        }
        return resposta(null, true, 'Registro não encontrado!');
    }

    public function interagir(Request $request) {
        $request->validate([
            'id' => 'required',
            'descricao' => 'required'
        ]);
        $situacao = SituacaoClienteMes::find($request->id);
        if ($situacao) {
            $interacao = InteracaoCliente::create([
                'idcliente' => $situacao->idcliente,
                'descricao' => $request->descricao,
                'acao' => 'I',
                'status' => 'A'
            ]);
            return resposta($interacao);
        }
        return resposta(null, true, 'Registro não encontrado!');
    }
}
