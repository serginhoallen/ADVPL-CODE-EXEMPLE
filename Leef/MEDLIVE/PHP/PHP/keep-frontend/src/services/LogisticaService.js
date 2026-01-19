import http from '@/plugins/axios';

class LogisticaService {
    
    getMonitor(page, perpage, filter, order, filtroclientes) {
        return http.get('logistica/monitor', {
            params: {
                page: page,
                perpage: perpage,
                filtro: filter,
                order: order,
                filtroclientes: filtroclientes
            }
        })
    }

    getControleTerceiros(page, perpage, filter, order) {       
        return http.get('views/controleterceiros', {
            params: {
                page: page,
                perpage: perpage,                
                filtro: filter,                
                order: order                
            }
        })
    }

    getFaturamentoDivergente(page, perpage, filter, order, somDiferencaFatCol, somDiferencaColFat) {       
        let params = {
            page: page,
            perpage: perpage,                
            filtro: filter,                
            order: order
        }
        if(somDiferencaFatCol) params.somenteFatCol = somDiferencaFatCol
        if(somDiferencaColFat) params.somenteColFat = somDiferencaColFat
        return http.get('views/fatdivergente', {
            params
        })
    }


    getLotes(page, perpage, filter, order, bloq = false) {       
        let params = {
            page: page,
            perpage: perpage,
            filtro: filter,
            order: order,  
            with: '["produto:B1_DESC,B1_COD,B1_FILIAL", "bloqueios.produto:B1_DESC,B1_COD,B1_FILIAL"]'              
        }
        if(bloq == true) params.bloqueados = true       
        return http.get('protheus/lotes', {
            params
        })
    }   

    getPosicaoOrdens() {
        return http.get('spark/posicaoordens')
    }

    getRecebimentos(page, perpage, filter, order) {
        return http.get('spark/recebimento', {
            params: {
                page: page,
                perpage: perpage,
                filtro: filter,
                order: order,
            }
        })
    }

    bloquearLote(dados){
        return http.post('protheus/bloqueiolote/bloquear', dados)
    }

    liberarBloqueio(dados){
        return http.post('protheus/bloqueiolote/liberar', dados)
    }

    getEstoques(page, perpage, filter, order, porproduto, semaenderecar, porvalidade = false, aenderecar = false, filtrofilial = false) {
        return http.get('spark/divestoque', {
            params: {
                page: page,
                perpage: perpage,
                filtro: filter,
                order: order,
                porproduto: porproduto,
                semaenderecar: semaenderecar,
                porvalidade: porvalidade,
                aenderecar: aenderecar,
                filial_sp: filtrofilial
            }
        })
    }

    ajustarLote(dados){
        return http.post('protheus/estoques/ajustar', dados)
    }

    getEnderecamentos(page, perpage, filter, order, tipo = null) {
        return http.get('protheus/enderecamentos', {
            params: {
                page: page,
                perpage: perpage,
                filtro: filter,
                order: order,
                with: '["produto:B1_FILIAL,B1_COD,B1_DESC","fornecedor:A2_COD,A2_LOJA,A2_NOME"]',
                tipo: tipo
            }
        })
    }

    callEnderecar(dados) {
        return http.post('protheus/enderecamentos/enderecar', dados)
    }

    getAgendamentoRec(page, perpage, filter, order, naoagendados = false) {
        return http.get('logistica/agendarecebimento', {
            params: {
                page: page,
                perpage: perpage,
                filtro: filter,
                order: order,
                with: '["notafiscal:R_E_C_N_O_,F1_DOC,F1_SERIE,F1_FORNECE,F1_LOJA,F1_CHVNFE","notafiscal.fornecedor:A2_COD,A2_LOJA,A2_NOME"]',
                naoagendados: naoagendados
            }
        })
    }

    postAgendamentoRec(dados) {
        return http.post('logistica/agendarecebimento', dados)
    }

    putAgendamentoRec(dados, id) {
        return http.put('logistica/agendarecebimento/' + id, dados)
    }

    delAgendamentoRec(id) {
        return http.delete('logistica/agendarecebimento/' + id)
    }

    getProdutosAgendamentoRec(chave) {
        return http.get('logistica/agendarecebimento/produtos', {
            params: {
                chave: chave
            }
        })
    }

    notasAClassific() {
        return http.get('protheus/notasentrada', {
            params: {
                colunas: "F1_DOC,F1_SERIE,R_E_C_N_O_",
                filtro: '[["F1_STATUS","=",""]]'
            }
        })
    }

    getExecucaoPedidos(page, perpage, filter, order, filtroclientes, filtrotermolabil = false) {
        return http.get('views/execucaopedidos', {
            params: {
                page: page,
                perpage: perpage,
                filtro: filter,
                order: order,
                filtroclientes: filtroclientes,
                termolabil: filtrotermolabil
            }
        })
    }

    gerarOrdens(dados) {
        return http.post('views/execucaopedidos/gerar', dados)
    }

    getPedidosSpark(page, perpage, filter, order, filtronaoimpressos, filtrofaturados, filial) {
        return http.get('spark/retornos', {
            params: {
                page: page,
                perpage: perpage,
                filtro: filter,
                order: order,
                naoimpressos: filtronaoimpressos,
                faturadas: filtrofaturados,
                filial: filial
            }
        })
    }

    imprimirEtiqueta(dados) {
        return http.post('spark/impetiqueta', dados)
    }

    gerarDoc(dados) {
        return http.post('spark/gerarnf', dados)
    }

    addMensagemExpedicao(dados) {
        return http.post('spark/mensagemexpedicao', dados)
    }

    buscaItensOrdem(ordem) {
        return http.get('protheus/pedidosvenda/buscaordem', {
            params: {
                ordem: ordem
            }
        })
    }

    estornarOrdem(ordem) {
        return http.get('views/execucaopedidos/estornarordem', {
            params: {
                ordem: ordem
            }
        })
    }

    imprimirSaoMiguel(lista) {
        return http.post('logistica/monitor/saomiguel', {
            notas: lista
        })
    }

    downloadNotaFiscal(filial, nota) {
        return http.post('logistica/monitor/imprimir', {
            filial: filial,
            notafiscal: nota
        }, {
            headers: {'Content-Type': 'application/json' },
            responseType: 'arraybuffer'
        })
    }

    getEstoquesB2(page, perpage, filter, order, comsaldo = false, abrirlote = false) {
        return http.get('protheus/demandas', {
            params: {
                colunas: 'B2_FILIAL,B2_COD,B2_LOCAL,B2_QATU,R_E_C_N_O_,B2_QACLASS',
                with: 'produto:B1_FILIAL,B1_COD,B1_DESC',
                page: page,
                perpage: perpage,
                filtro: filter,
                order: order,
                somatorios: true,
                saldo: comsaldo,
                abrirlote: abrirlote
            }
        })
    }

    getKardexProtheus(filial, produto, armazem, dataini, datafim = null, lote = null) {
        return http.post('protheus/produtos/kardex', {
            codigo: produto,
            filial: filial,
            local: armazem,
            lote: lote,
            dataini: dataini,
            datafim: datafim,
        })
    }

    getEstoqueBloqSpark() {
        return http.get('views/estoquebloqspark')
    }

    getItensBloqSpark(chave) {
        return http.get('views/estoquebloqspark/itensbloq', {
            params: {
                chave: chave
            }
        })
    }

    desbloquearItens(chave) {
        return http.get('views/estoquebloqspark/desbloquear', {
            params: {
                chave: chave
            }
        })
    }
}

export default new LogisticaService;