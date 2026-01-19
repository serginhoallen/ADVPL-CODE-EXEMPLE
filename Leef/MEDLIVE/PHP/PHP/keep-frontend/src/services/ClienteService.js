import http from '@/plugins/axios';

class ClienteService {
    getCliente(recno) {
        return http.get('/protheus/clientes/' + recno, {
            params: {
                colunas: 'A1_COD,A1_LOJA,A1_NOME,A1_CONTATO,A1_MUN,A1_EST,A1_TEL,A1_VEND,A1_CLASVEN,A1_MDIAVLT,A1_END,A1_CGC,A1_BAIRRO,R_E_C_N_O_',
                with: 'vendedor:A3_COD,A3_NOME'
            }
        });
    }

    getComboClientes() {
        return http.get('/protheus/clientes', {
            params: {
                colunas: 'A1_COD,A1_LOJA,A1_NOME,R_E_C_N_O_',
                filtro: '[["A1_MSBLQL","=","2"]]',
                order: 'A1_NOME'
            }
        });
    }

    getStatus(codigo, loja) {
        return http.get('crm/dashboardcliente/status', {
            params: {
                codigo: codigo,
                loja: loja
            }
        })
    }

    getDocumentos(codigo, loja) {
        return http.get('crm/dashboardcliente/documentos', {
            params: {
                codigo: codigo,
                loja: loja
            }
        })
    }

    getCredito(codigo, loja) {
        return http.get('crm/dashboardcliente/credito', {
            params: {
                codigo: codigo,
                loja: loja
            }
        })
    }

    getRecorrencia(codigo, loja, tabela) {
        return http.get('crm/dashboardcliente/recorrencia', {
            params: {
                codigo: codigo,
                loja: loja,
                tabela: tabela
            }
        })
    }

    getDesempenho(codigo, loja, tipo) {
        return http.get('crm/dashboardcliente/desempenho', {
            params: {
                codigo: codigo,
                loja: loja,
                tipo: tipo
            }
        })
    }

    getVendasClasse(codigo, loja, tipo) {
        return http.get('crm/dashboardcliente/vendasclasse', {
            params: {
                codigo: codigo,
                loja: loja,
                tipo: tipo
            }
        })
    }

    getLeitos(codigo, loja) {
        return http.get('crm/dashboardcliente/leitos', {
            params: {
                codigo: codigo,
                loja: loja
            }
        })
    }

    getProdutosFaturados(codigo, loja, produto) {
        return http.get('crm/dashboardcliente/produtosfaturados', {
            params: {
                codigo: codigo,
                loja: loja,
                produto: produto
            }
        })
    }

    getUltCotacao(codigo, loja) {
        return http.get('crm/dashboardcliente/ultimascotacoes', {
            params: {
                codigo: codigo,
                loja: loja
            }
        })
    }

    getCotacaoDet(codigo, loja, numero) {
        return http.get('crm/dashboardcliente/cotacao', {
            params: {
                codigo: codigo,
                loja: loja,
                cotacao: numero
            }
        })
    }

    getChamados(codigo, loja) {
        return http.get('crm/dashboardcliente/chamadossac', {
            params: {
                codigo: codigo,
                loja: loja
            }
        })
    }

    getPedidos(codigo, loja) {
        return http.get('crm/dashboardcliente/pedidos', {
            params: {
                codigo: codigo,
                loja: loja
            }
        })
    }

    getVisitas(codigo, loja, id) {
        let link = 'crm/dashboardcliente/visitas'
        if (id) {
            link = link + '/' + id
        }
        return http.get(link, {
            params: {
                codigo: codigo,
                loja: loja
            }
        })
    }

    getTitulosAbertos(codigo, loja) {
        return http.get('protheus/titulos', {
            params: {
                colunas:'E1_FILIAL,E1_NUM,E1_EMISSAO,E1_VENCREA,E1_SALDO,E1_VALOR',
                filtro: '[["E1_CLIENTE","=","' +codigo+ '"],["E1_LOJA","=","' +loja+ '"],["E1_SALDO",">", "0"]]'
            }
        })
    }

    getContatos(cliente, loja) {
        let params = !cliente ? {} : { filtro: '[["U5_CLIENTE","=","' + cliente + '"],["U5_LOJA","=","' + loja + '"]]'}
        return http.get('protheus/contatos', { params })
    }

    getContato(recno) {
        return http.get('protheus/contatos' + '/' + recno);
    }

    setContato(dados) {
        return http.post('protheus/contatos', dados)
    }

    editContato(recno, dados) {
        return http.put('protheus/contatos/' + recno, dados)
    }

    delContato(recno) {
        return http.delete('protheus/contatos/' + recno)
    }

    getPotencialVendas(codigo, loja) {
        return http.get('crm/dashboardcliente/potencialvendas', {
            params: {
                codigo: codigo,
                loja: loja
            }
        })
    }

    getInteracoes(cliente){
        return http.get('ia/interacaocliente', {
            params: {
                filtro:'[["idcliente","=","' + cliente +  '"]]'
            }
        })
    }

    addInteracao(dados){
        return http.post('ia/interacaocliente', dados)
    }

    addCotacao(dados){
        return http.post('ia/cotacoes', dados)
    }

    getCotacoes(idinteracao){
        return http.get('ia/cotacoes', {
            params:{
                filtro:'[["idinteracao","=","' + idinteracao +  '"]]'
            }
        })
    }

    updateCotacao(id, dados){
        return http.put('ia/cotacoes/' + id, dados)
    }

    updateInteracao(id, dados){
        return http.put('ia/interacaocliente/' + id, dados)
    }

    clientesInativando() {
        return http.get('comercial/clientesinativando')
    }

    bloqueios() {
        return http.get('comercial/verificabloqueio')
    }

    sendJustificativa(dados) {
        return http.post('comercial/justificar', dados)
    }

    sendInteracao(dados) {
        return http.post('comercial/interagir', dados)
    }
}

export default new ClienteService;