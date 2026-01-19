import http from '@/plugins/axios';

class SacService {
    getSacs(cliente, status){
        let filtros = cliente ? '[["recno_sa1", "=", "' + cliente + '"]]' : ""
        return http.get('sac/chamados', {
            params: {
                filtro: filtros,
                with: '["contato","usuario"]',
                status: status.join(",")
            }
        })
    }

    getSac(id){
        return http.get('sac/chamados/' + id, {
            params: {
                with: '["itens.produto:B1_COD,B1_DESC,R_E_C_N_O_","contato","usuario","cliente:A1_COD,A1_LOJA,A1_TEL,A1_VEND,A1_NOME,A1_CGC,A1_MUN,A1_EST,R_E_C_N_O_,A1_MMAILCO","tarefas:idtarefa,idorigem,idusuario,descricao,data_ini,data_fim","tarefas.usuario:idusuario,nome"]'
            }
        })
    }

    getPendencias(){
        return http.get('tarefas', {
            params: {
                with: '["interacoes", "usuario"]',
            }
        })
    }

    newSac(dados){
        return http.post('sac/chamados', dados)
    }

    deleteSac(id){
        return http.delete('sac/chamados/' + id)
    }

    editSac(id, dados){
        return http.put('sac/chamados/' + id, dados)
    }

    encerrarSac(id) {
        return http.get('sac/chamados/finalizar/' + id)
    }

    reabrirSac(id) {
        return http.get('sac/chamados/reabrir/' + id)
    }

    getInteracoesSac(sac){
        return http.get('sac/interacoes', {
            params: {
                filtro: '[["idsac", "=", "' + sac + '"]]',
                with: '["usuario","arquivos"]'
            }
        })
    } 

    newInteracaoSac(dados){
        return http.post('sac/interacoes', dados)
    }

    downloadArquivo(idarquivo) {
        return http.get('sac/arquivos/' + idarquivo, {
            responseType: 'arraybuffer'
        })
    }

    listaGrid(page, perpage, filter, order, status) {
        return http.get('sac/chamados', {
            params: {
                page: page,
                perpage: perpage,
                filtro: filter,
                order: order,
                status: status.join(","),
                with: '["cliente:A1_FILIAL,A1_COD,A1_NOME,R_E_C_N_O_","usuario","contato","interacoes.usuario"]'
            }
        })
    }

    addArquivo(dados){
        return http.post('sac/arquivos', dados, {
            headers: {'Content-Type': 'multipart/form-data' }
        })
    }

    getParametros(tipo){
        let filtro = tipo ? '[["tipo", "=", "' + tipo + '"]]' : ""
        return http.get('sac/parametros', {
            params:{
                filtro: filtro,
            }
        })
    }

    newParametro(dados){
        return http.post('sac/parametros', dados)
    }

    editParametro(id, dados){
        return http.put('sac/parametros/' + id, dados)
    }

    deleteParametro(id){
        return http.delete('sac/parametros/' + id)
    }

    getTarefas() {
        return http.get('tarefas', {
            params: {
                with: '["usuario","interacoes","chamadoSac:idchamado,recno_sa1"]',
                filtro: '[["tipo","=","SAC"]]'
            }
        })
    }

    getDadosNF(recnonf) {
        return http.get('protheus/notassaida/' + recnonf, {
            params: {
                colunas: 'F2_FILIAL,F2_DOC,F2_SERIE,F2_CLIENTE,F2_LOJA,R_E_C_N_O_,F2_VALBRUT',
                with: '["itens.produto:B1_FILIAL,B1_COD,B1_DESC,R_E_C_N_O_"]'
            }
        })
    }

    getDadosNFEntrada(recnonf) {
        return http.get('protheus/notasentrada/' + recnonf, {
            params: {
                colunas: 'F1_FILIAL,F1_DOC,F1_SERIE,F1_FORNECE,F1_LOJA,R_E_C_N_O_,F1_VALBRUT'
            }
        })
    }
}

export default new SacService;
