<?php

namespace App\Http\Controllers\Resources;
use DB;
use Illuminate\Http\Request;

use App\Models\Protheus\SB1;

class ViewsFatPendenteContratos extends ResourceController {
    protected $is_view = true;
    protected $colunas = ['R_E_C_N_O_','RECNOCLI','RECNOPED','RECNOCONTR','RECNOPROD','A1_NOME','A1_COD','A1_LOJA','A1_CGC','A1_MUN','A1_EST','A1_MEMPCMP','C6_NUM','C6_ITEM','C5_EMISSAO','C6_PRODUTO','B1_COD','B1_TIPO','B1_MCLASSE','B1_MSUBCLA','B1_DESC','B1_MCODF','B1_MFABR','DESCGEN','C5_EMPENH','B1_UPRC','B1_ALTER','C5_MDCONTR','CN9_MPZENT','CN9_REVISA','CN9_REVATU','FATUADO','PENDENTE','VALOR','DISPONIVEL','DISPONIVEL_ENDERECAR','DISPONIVEL_ALTERNATIVO','DISPONIVEL_ALT_ENDERECAR','ALTERNATIVO_CLASSE','ALTERNATIVO_CLASSE_END','TOTAL_PEDIDO','MC_PERCENT','BLOQUEIO_ESTOQUE','BLOQUEIO_CREDITO','BLOQUEIO_WMS','FILIAL','C6_QTDVEN'];
    

    public function get(Request $request){
        $query = DB::connection('totvsbi')->table('vw_faturamento_pendente_publico');
        if($cliente = $request->get('cliente')) {
            $cliente = strtoupper($cliente);
            $query->where('A1_COD', 'like', "%$cliente%")->orWhere('A1_NOME', 'like', "%$cliente%");                        
        }
        if($produto = $request->get('produto')) {    
            $produto = strtoupper($produto);            
            $query->where('B1_COD', 'like', "%$produto%")->orWhere('B1_DESC', 'like', "%$produto%");           
        }
        if($fornecedor = $request->get('fornecedor')) { 
            $fornecedor = strtoupper($fornecedor);               
            $query->where('B1_MCODF', 'like', "%$fornecedor%")->orWhere('B1_MFABR', 'like', "%$fornecedor%");         
        }
        if($contrato = $request->get('contrato')) {              
            $query->where('C5_MDCONTR', $contrato);         
        }
        if($pedido = $request->get('pedido')) {              
            $query->where('C6_NUM', 'like', "%$pedido%");         
        }
        if($filial = $request->get('filial')) {              
            $query->where('FILIAL', $filial);         
        }
        $query = $this->applyParameters($request, $query);
        return resposta($this->fireQuery($request, $query));
    }

    public function alternativos(Request $request) {
        $request->validate([
            'produto' => 'required',
            'filial' => 'required'
        ]);
        $sb1 = SB1::where(['B1_FILIAL' => $request->filial, 'B1_COD' => $request->produto])->first();
        return resposta($sb1->alternativos($sb1));
    }
}


