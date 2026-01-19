<?php

namespace App\Http\Controllers\Resources;

use App\Models\Pharmalink\Pedido;
use App\Models\Protheus\SB1;
use App\Models\Protheus\SUA;
use App\Jobs\IntegracaoPharmalinkJob;

use Illuminate\Http\Request;
use DB;

class PharmalinkController extends ResourceController {
    protected $is_view = true;
    protected $colunas = ['id','cnpjEntrega','Nome','Codigo','Loja','Tipo','Projeto'];
    
    public function index(Request $request){
        $query = DB::table('vw_pedidos_pharmalink');
        $query = $this->applyParameters($request, $query);
        return resposta($this->fireQuery($request, $query));
    }

    public function itens(Request $request, $idpedido) {
        if ($pedido = Pedido::find($idpedido)) {
            $pedido->load('itens');
            $pedido->itens->transform(function($item) {
                $sb1 = SB1::where(['B1_FILIAL' => '0101', 'B1_CODGTIN' => $item->ean, 'B1_MSBLQL' => '2'])->first();
                if ($sb1) {
                    $item->{'descricao'} = $sb1->B1_DESC;
                    $item->{'recno_sb1'} = $sb1->R_E_C_N_O_;
                    $item->{'codigo'} = $sb1->B1_COD;
                } else {
                    $item->{'descricao'} = null;
                    $item->{'recno_sb1'} = null;
                    $item->{'codigo'} = null;
                }
                return $item;
            });
            return resposta($pedido, false, 'Consulta Realizada!');
        }
        return resposta(null, true, 'Pedido Pharmalink não encontrado');
    }

    public function naoAtender(Request $request) {
        $request->validate([
            'motivo' => 'required|in:01,02,03,04,05,06,07,08,09,10,11,12,13',
            'idpedido' => 'required|integer|exists:pharmalink_pedidos,id'
        ]);
        $pedido = Pedido::find($request->idpedido);
        $motivo = $request->motivo;
        DB::transaction(function() use($pedido, $motivo) {
            $pedido->itens->each(function($item) use($motivo){
                $item->update(['motivo' => $motivo, 'qtdAtendida' => 0]);
            });
            (new IntegracaoPharmalinkJob)->geraArqNaoAtendimento($pedido);
        });
    }

    public function gerarCotacao(Request $request) {
        $request->validate([
            'itens' => 'required|array',
            'recno' => 'required|integer',
            'id' => 'required|integer|exists:pharmalink_pedidos,id'
        ]);
        (new IntegracaoPharmalinkJob)->converterEmCotacao($request->all());
        return resposta($request->all());
    }
}
