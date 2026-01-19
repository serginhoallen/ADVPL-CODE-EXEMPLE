import http from '@/plugins/axios';

class ComprasService {
    
    getParametros() {
        return http.get('nfe/agendamentos');
    }

    editParametro(id, dados) {
        return http.put('nfe/agendamentos/' + id, dados);
    }

    novoParametro(dados) {
        return http.post('nfe/agendamentos', dados);
    }

    deleteParametro(id) {
        return http.delete('nfe/agendamentos/' + id);
    }

    ImprimirNF(chave) {
        const form = new FormData;
        form.append('chave', chave);
        return http.post('nfe/imprimirnfecompra', form, {
            headers: {'Content-Type': 'multipart/form-data' },
            responseType: 'arraybuffer'
        })
    }

    getPredicao(produto, fabricante, tipo, grupo, classe, giro, dias, negativos, comprador) {
        return http.get('compras/predicao', {        
            params: {
                produto: produto,
                fabricante: fabricante,
                tipo: tipo,
                grupo: grupo,
                classe: classe,
                giro: giro,
                dias: dias,
                negativos: negativos,
                comprador: comprador
            }
        })
    }

    getItensColocados(page, perpage, filter, order) {
        return http.get('compras/itenscolocados', {
            params: {
                page: page,
                order: order,
                filtro: filter,
                perpage: perpage
            }
        })
    }

    getCompradorFornecedor() {
        return http.get('compras/compradorfornecedor');
    }

    newCompradorFornecedor(dados){
        return http.post('compras/compradorfornecedor', dados);
    }

    editCompradorFornecedor(id, dados) {
        return http.put('compras/compradorfornecedor/' + id, dados)
    }

    deleteCompradorFornecedor(id){
        return http.delete('compras/compradorfornecedor/' + id)
    }
}

export default new ComprasService;