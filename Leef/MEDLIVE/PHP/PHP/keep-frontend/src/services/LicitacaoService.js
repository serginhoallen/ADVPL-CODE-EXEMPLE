import http from '@/plugins/axios';

class LicitacaoService {
    buscaRegistros(dados) {
        return http.post('jobs/licitacoes/registros', dados, {
            headers: { 'Content-Type': 'multipart/form-data' },
            responseType: 'arraybuffer'
        })
    }
    getContratosPendentes(page, itemsPerPage, order, orderDesc, cliente, pedido, produto, contrato, fornecedor, filial){
        if(orderDesc) order += '|desc'
        let params = {
            perpage: itemsPerPage,             
            page: page, 
            order: order,                                        
        }       

        if(cliente != '' && cliente != undefined) params.cliente = cliente
        if(produto != '' && produto != undefined) params.produto = produto
        if(pedido != '' && pedido != undefined) params.pedido = pedido
        if(contrato != null && contrato != undefined) params.contrato = contrato
        if(fornecedor != null && fornecedor != undefined) params.fornecedor = fornecedor
        if(filial != '' && filial != undefined) params.filial = filial
        
        return http.get('views/contratos/fatpendente', {        
            params
        })
    }

    postInteracao(interacao) {
        return http.post('licitacoes/interacaopendcontratos', interacao)
    }

    listaInteracoes(produto, cliente, contrato, pedido){
        if(!produto) produto = 0
        if(!cliente) cliente = 0
        if(!contrato) contrato = 0
        if(!pedido) pedido = 0
        return http.get('licitacoes/interacaopendcontratos', {
            params: {
                with: 'usuario',
                filtro: '[[["recno_produto","=",'+produto+'],"or",["recno_cliente","=",'+cliente+'],"or",["recno_pedido","=",'+pedido+'],"or",["recno_contrato","=",'+contrato+']]]'
            }
        })
    }

    getContratosProtheus(page, perpage, filter, order, summary) {
        order = order || 'R_E_C_N_O_|desc'
        return http.get('protheus/contratos', {
            params: {
                colunas: 'R_E_C_N_O_,CN9_NUMERO,CN9_FILIAL,CN9_REVISA,CN9_MNOME,CN9_VLINI,CN9_SALDO,CN9_DTINIC,CN9_DTFIM',
                with: 'pessoa.cliente:A1_COD,A1_LOJA,A1_FILIAL,A1_NOME,A1_MUN,A1_EST',
                page: page,
                order: order,
                filtro: filter,
                perpage: perpage,
                summary: summary,
                custom: 'ultimaRevisao'
            }
        })
    }

    getContrato(recno) {
        return http.get('protheus/contratos/' + recno, {
            params: {
                with: '["itens.produto:B1_FILIAL,B1_COD,B1_MFABR","pedidos:C5_FILIAL,C5_NUM,R_E_C_N_O_,C5_MDCONTR"]'
            }
        })
    }

    getPedidosNotas(contrato) {
        return http.get('protheus/contratos/pedidosxnotas/' + contrato)
    }

    getInteracoesContrato(recno) {
        return http.get('protheus/contratos/interacoes/' + recno)
    }

    getArquivosContrato(recno_contrato) {
        return http.get('licitacoes/contratoarquivo', {
            params: {
                filtro: '[["recno_cn9","=","'+ recno_contrato +'"]]'
            }
        })
    }

    deletarArquivoContrato(idarquivo) {
        return http.delete('licitacoes/contratoarquivo/' + idarquivo)
    }

    downloadArquivoContrato(idarquivo) {
        return http.get('licitacoes/contratoarquivo/' + idarquivo, {
            responseType: 'arraybuffer'
        })
    }

    novoArquivoContrato(dados){
        return http.post('licitacoes/contratoarquivo', dados, {
            headers: {'Content-Type': 'multipart/form-data' }
        })
    }

    getItensAlternativos(filial, produto) {
        return http.get('views/contratos/fatpendente/alternativos', {
            params: {
                filial: filial,
                produto: produto
            }
        })
    }

    getLicitacaoProdutos(page, perpage, filter, order) {
        return http.get('licitacoes/produtos', {
            params: {
                page: page,
                order: order,
                filtro: filter,
                perpage: perpage
            }
        })
    }

    addLicitacaoProdutos(data) {
        return http.post('licitacoes/produtos', data)
    }

    editLicitacaoProdutos(id, data) {
        return http.put('licitacoes/produtos/' + id, data)
    }

    deleteLicitacaoProdutos(id) {
        return http.delete('licitacoes/produtos/' + id)
    }

    getTabelasICM() {
        return http.get('licitacoes/produtos/tabelasicm')
    }

    getLicitacaoPreferencia(page, perpage, filter, order) {
        return http.get('licitacoes/licitapreferencias', {
            params: {
                page: page,
                order: order,
                filtro: filter,
                perpage: perpage,
                with: 'produto'
            }
        });
    }

    addLicitacaoPreferencia(dados) {
        return http.post('licitacoes/licitapreferencias', dados)
    }

    editLicitacaoPreferencia(id, data) {
        return http.put('licitacoes/licitapreferencias/' + id, data)
    }

    deleteLicitacaoPreferencia(id) {
        return http.delete('licitacoes/licitapreferencias/' + id)
    }
}

export default new LicitacaoService;