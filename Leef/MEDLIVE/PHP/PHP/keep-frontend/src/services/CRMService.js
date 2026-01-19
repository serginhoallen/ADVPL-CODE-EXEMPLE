import http from '@/plugins/axios';
import moment from 'moment'

class CRMService {
    /**
     * Gráfico desempenho
     */
    getGraficoDesempenho(tabela, filtro, vendedor, nucleo) {
        let params = {
            vendedor: vendedor,
            nucleo: nucleo
        }
        if (tabela) {
            params.tabela = tabela
        }
        if (filtro) {
            params.filtro = filtro
        }
        return http.get('crm/dashboardvendas/desempenhovendas',{
            params: params
        })
    }

    getDadosNucleos(id) {
        if(!id) id = '';
        return http.get('/crm/nucleos', {
            id: id
        })
    }

    getVendedores(idNucleo){
        let filtro = !idNucleo ? '' : '["idnucleo","=","' + idNucleo + '"]'
        return http.get('crm/nucleovendedores', {
            params:{
                filtro: filtro
            }
        })
    }

    insereVendedor(data){
        return http.post('crm/nucleovendedores', {
            codigo_protheus: data.codigo_protheus,
            idnucleo: data.idnucleo
        })
    }

    removeVendedor(id){
        return http.delete('crm/nucleovendedores/' + id)
    }

    insereMeta(data){
        return http.post('crm/vendedoresmetas', {
            codigo_protheus: data.codigo_protheus,
            idnucleo: data.idnucleo,
            meta: data.meta,
            periodo: data.periodo
        })
    }

    removeMeta(id){
        return http.delete('crm/vendedoresmetas/' + id)
    }

    getVendedoresProtheus(){
        return http.get('protheus/vendedores', {
            params:{
                colunas: "A3_COD,A3_NOME",
                order: "A3_NOME",
                filtro:'[["A3_MSBLQL","=","2"]]'
            }
        })
    }

    novoNucleo(data) {
        return http.post('/crm/nucleos', {
            nome: data.nome,
            descricao: data.descricao
        })
    }

    getVendedoresMetas(page, perpage, filter, order, tipo = null) {
        return http.get('crm/metasatuais', {
            params: {
                page: page,
                order: order,
                filtro: filter,
                perpage: perpage,
                with: '["nucleo","vendedor:A3_COD,A3_NOME"]',
                tipo: tipo
            }
        })
    }

    getMetasGerais(){
        return http.get('crm/metas')
    }

    atualizaMetaGeral(id, params){
        return http.put('crm/metas/' + id, params)
    }

    atualizaMeta(id, params){
        return http.put('crm/vendedoresmetas/' + id, params)
    }

    insereMetaGeral(data){
        return http.post('crm/metas', {
            Ano: data.Ano,
            Mes: data.Mes,
            Segmento: data.Segmento,
            VlrMetaMes: data.VlrMetaMes,
            NumDias: data.NumDias,
            PerMCMes: data.PerMCMes
        })
    }

    deletaMetaGeral(id){
        return http.delete('crm/metas/' + id)
    }

    getProdutosEspecialidades(id){
        let filtro = !id ? '' : '[["idespecialidade","=","'+ id +'"]]'
        return http.get('crm/produtosespecialidades', {
            params: {
                filtro: filtro
            }
        })
    }

    insereProdutosEspecialidades(data){
        return http.post('crm/produtosespecialidades', {
            codigo_protheus: data.codProduto,
            idespecialidade: data.idEspecialidade,
            observacoes: data.observacao,
        })
    }

    atualizaProdutosEspecialidades(id, params){
        return http.put('crm/produtosespecialidades/' + id, params)
    }

    removeProdutosEspecialidades(id){
        return http.delete('crm/produtosespecialidades/' + id)
    }

    getEspecialidades(){
        return http.get('crm/especialidades')
    }

    /**
     * Dados para gráfico de vendas em pizza
     */
    getGraficoVendasClasses(tabela, vendedor, nucleo) {
        return http.get('crm/dashboardvendas/vendasclasse', {
            params: {
                tabela: tabela,
                vendedor,
                nucleo
            }
        })
    }

    /**
     * Busca pedidos bloqueados
     */
    getPedidosBloqueados(vendedor = null, nucleo = null) {
        return http.get('protheus/pedidosvenda/bloqueados', {
            params: {
                vendedor: vendedor,
                nucleo: nucleo
            }
        }).then(res => {
            let lista = [];
            res.data.dados.regra.forEach(item => {
                let valor = 0
                item.itens.forEach((i) => valor + i.C6_VALOR)

                lista.push({
                    pedido: item.C5_NUM,
                    cliente: item.cliente.A1_NOME,
                    motivo: 'Blq. Regra',
                    valor: item.itens.reduce((prev, i) => { 
                        return { C6_VALOR: Number(prev.C6_VALOR) + Number(i.C6_VALOR) }
                    }).C6_VALOR,
                    nf: item.nf
                })
            })
            res.data.dados.financeiro.forEach(item => {
                lista.push({
                    pedido: item.C5_NUM,
                    cliente: item.cliente.A1_NOME,
                    motivo: 'Blq. Crédito',
                    valor: item.itens.reduce((prev, i) => { 
                        return { C6_VALOR: Number(prev.C6_VALOR) + Number(i.C6_VALOR) }
                    }).C6_VALOR,
                    nf: item.nf
                })
            })
            res.data.dados.separacao.forEach(item => {
                lista.push({
                    pedido: item.C5_NUM,
                    cliente: item.cliente.A1_NOME,
                    motivo: 'Em Separação',
                    valor: item.itens.reduce((prev, i) => { 
                        return { C6_VALOR: Number(prev.C6_VALOR) + Number(i.C6_VALOR) }
                    }).C6_VALOR,
                    nf: item.nf
                })
            })
            return lista;
        }).catch(err => console.log(err))
    }

    /**
     * Busca chamados SAC
     */
    getChamadosSac(vendedor = null, nucleo = null) {
        return http.get('crm/dashboardvendas/chamadossac', {
            params: {
                vendedor: vendedor,
                nucleo: nucleo
            }
        })
    }

    getDadosLeitos(vendedor = null, nucleo = null) {
        return http.get('crm/dashboardvendas/potencialleitos', {
            params: {
                vendedor: vendedor,
                nucleo: nucleo
            }
        })
    }

    getDadosClientesInativando() {
        return http.get('crm/dashboardvendas/clientesinativando')
    }

    getNfsDevolucao(vendedor = null, nucleo = null) {
        return http.get('crm/dashboardvendas/notasdevolucao', {
            params: {
                vendedor: vendedor,
                nucleo:nucleo
            }
        })
    }

    getSituacaoClientes(vendedor = null, nucleo = null) {
        return http.get('crm/dashboardvendas/situacaoclientes', {
            params: {
                vendedor: vendedor,
                nucleo: nucleo
            }
        })
    }

    getCarteiraClientesVendedor(vendedor = null, nucleo = null) {
        return http.get('crm/dashboardvendas/carteiraclientes', {
            params: {
                vendedor: vendedor,
                nucleo: nucleo
            }
        })
    }

    getClientesProtheus(filtros){
        let keys = Object.keys(filtros);
        let filtroComposto = []
        for(let i in keys){
            if(typeof(filtros[keys[i]]) === 'object' && filtros[keys[i]].length > 1){
                let arr = []
                for(let x in filtros[keys[i]]){
                    arr.push('["' + keys[i] + '","contains","' + filtros[keys[i]][x] + '"]', '"or"')
                }
                arr = arr.slice(0, arr.length - 1)
                filtroComposto.push(arr)
            }else{
                filtroComposto.push('["' + keys[i] + '","contains","' + filtros[keys[i]] + '"]')
            }
        }
        let filtro = keys.length == 0 ? '' : '[' + filtroComposto.join() + ']'
        return http.get('protheus/clientes', {
            params:{
                with: 'vendedor:A3_COD,A3_NOME',
                colunas: 'A1_COD,A1_CGC,A1_NOME,A1_CONTATO,A1_CODSEG,A1_MUN,A1_EST,A1_TEL,A1_LOJA,R_E_C_N_O_,A1_VEND',
                filtro: filtro,
                custom: 'situacao'
            }
        })
    }

    getClientesPesquisa(filtros){
        let keys = Object.keys(filtros);
        let filtroComposto = []
        for(let i in keys){
            if(typeof(filtros[keys[i]]) === 'object' && filtros[keys[i]].length > 1){
                let arr = []
                for(let x in filtros[keys[i]]){
                    arr.push('["' + keys[i] + '","contains","' + filtros[keys[i]][x] + '"]', '"or"')
                }
                arr = arr.slice(0, arr.length - 1)
                filtroComposto.push(arr)
            }else{
                filtroComposto.push('["' + keys[i] + '","contains","' + filtros[keys[i]] + '"]')
            }
        }
        let filtro = keys.length == 0 ? '' : '[' + filtroComposto.join() + ']'
        return http.get('protheus/clientes', {
            params:{
                with: 'vendedor:A3_COD,A3_NOME',
                colunas: 'A1_COD,A1_CGC,A1_NOME,A1_CONTATO,A1_CODSEG,A1_MUN,A1_EST,A1_TEL,A1_LOJA,R_E_C_N_O_,A1_VEND',
                filtro: filtro,
                custom: 'situacao'
            }
        })
    }


    getClientesDx(page, perpage, filter, order) {
        return http.get('protheus/clientes', {
            params: {
                colunas: 'A1_COD,A1_NOME,A1_CONTATO,A1_CODSEG,A1_MUN,A1_EST,A1_TEL,A1_LOJA,R_E_C_N_O_,A1_VEND',
                page: page,
                order: order,
                filtro: filter,
                perpage: perpage,
                with: 'vendedor:A3_COD,A3_NOME',
                custom: 'situacao'
            }
        })
    }

    getCarteiraClientes(page, perpage, filter, order, vendedor = null, situacao = null, nucleo = null) {
        let filtros = filter ? [JSON.parse(filter)] : []
        if (vendedor) {
            filtros.push(["CODVENDEDOR","=",vendedor],"or",["CODVENDEDOREXT","=",vendedor])
        }
        if (situacao) {
            filtros.push("SITUACAO","=",situacao)
        }
        return http.get('crm/carteiraclientes', {
            params: {
                page: page,
                order: order,
                filtro: JSON.stringify(filtros),
                perpage: perpage,
                nucleo: nucleo
            }
        })
    }

    getEstadosProtheus(){
        return http.get('protheus/clientes', {
            params:{
                colunas: 'A1_EST',
                groupby: 'A1_EST',
            }
        })
    }

    /**
     * Retorna valor de venda Dia e Mes
     */
    getDadosVendas(tabela, vendedor = null, nucleo = null) {
        return http.get('crm/dashboardvendas/resumovendas', {
            params: {
                tabela: tabela,
                vendedor: vendedor,
                nucleo: nucleo
            }
        })
    }

    /**
     * Retorna Meta Mes do Nucleo do vendedor
     */
    getMetaNucleo() {
        const date = new Date()
        const periodo = new Date(date.getFullYear(), date.getMonth(), 1)
        const usuario = JSON.parse(localStorage.usuario)
        return http.get('crm/nucleometas', {
            params: {
                filtro: '[["idnucleo","=","'+ usuario.idnucleo +'"],["periodo","=","'+ periodo.toISOString() +'"]]'
            }
        })
    }

    /**
     * Retorna Meta Mes do vendedor
     */
    getMetaVendedor(vendedor = null, nucleo = null) {
        const date = moment().date(1)
        const periodo = date.format('YYYY-MM-DD')
        return http.get('crm/vendedoresmetas', {
            params: {
                filtro: '[["periodo","=","'+ periodo +'"]]',
                vendedor: vendedor,
                nucleo: nucleo
            }
        })
    }

    /**
     * PME do vendedor
     */
    getPME(tabela, vendedor = null, nucleo = null) {
        return http.get('crm/dashboardvendas/pme', {
            params: {
                tabela: tabela,
                vendedor: vendedor,
                nucleo: nucleo
            }
        })
    }

    /**
     * Notas por periodo
     */
    getNotasPorPeriodo() {
        return http.get('crm/dashboardvendas/notasporperiodo')
    }

    /**
     * Recorrencias
     */
    getRecorrencia(tabela, idcliente, idproduto, page, itemsPerPage, order, orderDesc, onco, perfil, prox_contato, fabricante, vendedor, cliente, produto, nucleo) {
        if(orderDesc) order += '|desc'
        let params = {
            perpage: itemsPerPage,
            page: page,
            order: order,
            tabela: tabela,
            idproduto: idproduto,
            idcliente: idcliente,
            nucleo: nucleo
        }
        if(perfil != undefined && perfil != '') params.perfil = perfil
        if(produto != undefined && produto != '') params.produto = produto
        if(cliente != undefined && cliente != '') params.cliente = cliente
        if(prox_contato != undefined && prox_contato != '') params.prox_contato = prox_contato
        if(fabricante != undefined && fabricante != '') params.fabricante = fabricante
        if(vendedor != undefined && vendedor != '') params.vendedor = vendedor
        if(onco != false) params.onco = onco
        return http.get('crm/dashboardvendas/recorrencia', { params })
    }

    getInteracoes(idproduto, idcliente) {
        return http.get('crm/interacoes', {
            params: {
                filtro: '[["idproduto","=","'+ idproduto +'"],["idcliente","=","'+ idcliente +'"]]'
            }
        })
    }

    setInteracao(texto, idproduto, idcliente, situacao) {
        return http.post('crm/interacoes', {
            texto: texto,
            idproduto: idproduto,
            idcliente: idcliente,
            status: situacao
        })
    }

    getFabricantes(){
        return http.get('ia/fabricantes', {
            params: {
                order: 'nome'
            }
        })
    }

    getVendedoresRecorrencias(){
        return http.get('ia/vendedores', {
            params: {
                order: 'nome'
            }
        })
    }

    getCotacoesCliente(idcliente){
        return http.get('ia/cotacoescliente', {
            params: {
                filtro: '[["idcliente","=","'+ idcliente +'"]]',
                with: 'produto'
            }
        })
    }

    addCotacao(dados){
        return http.post('ia/cotacoescliente', dados)
    }

    updateCotacao(id, dados){
        return http.put('ia/cotacoescliente/' + id, dados)
    }

    getDadosGestaoCarteira(vendedor = null, nucleo = null) {
        return http.get('comercial/gestaocarteira', {
            params: {
                vendedor: vendedor,
                nucleo: nucleo
            }
        })
    }
}

export default new CRMService;
