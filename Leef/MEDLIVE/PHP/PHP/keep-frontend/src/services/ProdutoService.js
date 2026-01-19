import http from '@/plugins/axios';

class ProdutoService {
    getDados(page, perpage, filter, order) {
        return http.get('protheus/produtos', {
            params: {
                colunas: 'B1_FILIAL,B1_COD,B1_DESC,B1_MFABR,B1_MSBLQL,B1_CODGTIN,B1_UM,B1_CONV,B1_EDICONV,B1_REGMS,R_E_C_N_O_,B1_POSIPI,B1_GRTRIB,B1_CEST,B1_CODBAR,B1_MBASE,B1_VERFIS,B1_VERFAR,B1_MVALIDA,B1_MPORT,B1_MCONTRO',
                page: page,
                order: order,
                filtro: filter,
                perpage: perpage,
                custom: 'PF18,complemento'
            }
        })
    }

    updateProduto(id, changes) {
        return http.put('protheus/produtos/' + id, changes)
    } 

    getDemanda(page, perpage, filter, order){        
        return http.get('ia/demandas/demanda/analisecritica', {
            params: {                                 
                with: "produto.fabricante",
                page: page,
                order: order,
                filtro: filter,
                perpage: perpage,                 
            }
        })
    }

    getIAProdutos(fabricante){
        let filtro = ''
        if(fabricante) filtro = '[["idfabricante","=","' + fabricante + '"]]'
        return http.get('ia/produtos', {
            params: {
                filtro: filtro
            }
        })
    }

    getPrecificador(page, perpage, filter, order){        
        return http.get('protheus/produtos/precificador', {
            params: {                                 
                page: page,
                order: order,
                filtro: filter,
                perpage: perpage,             
            }
        })
    }

    getProdutosBionexo(page, perpage, filter, order, filtroTipo, filtroStatus){
        return http.get('comercial/expbionexo', {
            params: {                                 
                page: page,
                order: order,
                filtro: filter,
                perpage: perpage,
                tipo: filtroTipo,
                status: filtroStatus             
            }
        })
    }

    getExcelBionexo(tipo, status) {
        return http.post('comercial/excel', {  tipo: tipo, status: status }, {
            responseType: 'arraybuffer'
        })
    }
}

export default new ProdutoService;

