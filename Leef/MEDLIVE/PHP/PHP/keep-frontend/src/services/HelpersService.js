import http, { httpExt } from '@/plugins/axios'
var jsonp = require('jsonp');

class HelpersService {

    getEstados() {
        return httpExt.get('https://servicodados.ibge.gov.br/api/v1/localidades/estados');
    }

    getMunicipiosPorUF(uf) {
        return httpExt.get('https://servicodados.ibge.gov.br/api/v1/localidades/estados/'+ uf + '/municipios')
    }

    viaCep(cep) {
        return httpExt.get('https://viacep.com.br/ws/'+ this.somenteNumeros(cep) +'/json/');
    }

    receitaWS(cnpj, callback) {
        return jsonp('https://www.receitaws.com.br/v1/cnpj/' + this.somenteNumeros(cnpj), null, callback)
    }

    comboNaturezas() {
        return http.get('protheus/naturezas', {
            params: {
                colunas: 'ED_CODIGO,ED_DESCRIC'
            }
        })
    }

    comboCcustos() {
        return http.get('protheus/ccustos', {
            params: {
                colunas: 'CTT_CUSTO,CTT_DESC01'
            }
        })
    }

    comboNucleos() {
        return http.get('crm/nucleos');
    }

    comboClientes() {
        return http.get('protheus/clientes', {
            params: {
                colunas: 'A1_COD,A1_LOJA,A1_NOME,R_E_C_N_O_,A1_MUN,A1_EST'
            }
        })
    }

    comboProdutos($nfsaida = null) {
        return http.get('protheus/produtos', {
            params: {
                colunas: 'B1_COD,B1_DESC,R_E_C_N_O_',
                filtro: '["B1_FILIAL", "=", "0101"]',
                nfsaida: $nfsaida
            }
        })
    }

    comboNotasSaida(cliente) {
        return http.get('protheus/notassaida', {
            params: {
                colunas: 'F2_FILIAL,F2_DOC,R_E_C_N_O_',
                order: 'F2_EMISSAO|desc',
                filtro: '["F2_CLIENTE", "=","'+cliente+'"]'
            }
        })
    }

    comboNotasDevolucao(cliente, docorigem = null) {
        return http.get('protheus/notasentrada', {
            params: {
                colunas: 'F1_FILIAL,F1_DOC,R_E_C_N_O_',
                order: 'F1_EMISSAO|desc',
                // filtro: '["F1_FORNECE", "=","'+cliente+'"]',
                docorigem: docorigem
            }
        })
    }

    comboProspects(nome = '') {
        return http.get('protheus/prospects', {
            params: {
                colunas: 'US_COD,US_LOJA,US_NOME,R_E_C_N_O_',
                filtro: '[["US_NOME","contains","' + nome + '"]]'
            }
        })
    }

    getSingleProspect(id){
        return http.get('protheus/prospects', {
            params: {
                colunas: 'US_COD,US_LOJA,US_NOME,R_E_C_N_O_',
                filtro: '[["R_E_C_N_O_","=","' + id + '"]]'
            }
        })
    }

    comboContas(filt) {
        let params = { colunas: 'CT1_CONTA,CT1_DESC01' }
        if(filt) {
            params.filtro = '[["CT1_GRUPO", "=", "3"], "or", ["CT1_GRUPO", "=", "4"],"or", ["CT1_GRUPO", "=", "5"]]'
            params.order = 'CT1_CONTA'
        } else {
            params.filtro = '[["CT1_CLASSE","=","2"]]'
        }

        return http.get('protheus/contas', { params })
    }

    comboSegmentos() {
        return http.get('protheus/tabelagenerica', {
            params: {
                filtro: '[["X5_TABELA","=","T3"]]',
                colunas: 'X5_CHAVE,X5_DESCRI'
            }
        })
    }

    comboCEST() {
        return http.get('protheus/cest', {
            params: {
                colunas: 'F0G_CEST,F0G_DESCRI'
            }
        })
    }

    comboProdGrupoTrib() {
        return http.get('protheus/tabelagenerica', {
            params: {
                filtro: '[["X5_TABELA","=","21"]]',
                colunas: 'X5_CHAVE,X5_DESCRI'
            }
        })
    }

    comboVendedores(){
        return http.get('protheus/vendedores', {
            params:{
                colunas: "A3_COD,A3_NOME,A3_TIPO",
                order: "A3_NOME",
                filtro:'[["A3_MSBLQL","=","2"]]'
            }
        })
    }

    comboFornecedores(custom){
        return http.get('protheus/fornecedores', {
            params:{
                colunas: "A2_COD,A2_LOJA,A2_CGC,A2_NOME,A2_NREDUZ,R_E_C_N_O_",
                order: "A2_NOME",
                custom: 'apenasProdutos'
            }
        })
    }

    comboFornecedoresAll(custom) {
        return http.get('protheus/fornecedores', {
            params: {
                colunas: "A2_COD,A2_LOJA,A2_CGC,A2_NOME,A2_NREDUZ,R_E_C_N_O_",
                order: "A2_NOME"
            }
        })
    }

    comboTransportadoras(){
        return http.get('protheus/transportadoras', {
            params:{
                colunas: "A4_COD,A4_NOME,A4_NREDUZ,R_E_C_N_O_",
                order: "A4_NOME"
            }
        }) 
    }

    comboVeiculos(){
        return http.get('protheus/veiculos', {
            params:{
                colunas: "DA3_FILIAL,DA3_COD,DA3_DESC,DA3_PLACA,R_E_C_N_O_",
                order: "DA3_DESC"
            }
        })
    }

    comboMotoristas(){
        return http.get('protheus/motoristas', {
            params:{
                colunas: "DA4_FILIAL,DA4_COD,DA4_NOME,R_E_C_N_O_",
                order: "DA4_NOME"
            }
        })
    }

    comboContasBancarias() {
        return http.get('protheus/contasbancarias', {
            params: {
                colunas: 'EE_CODIGO,EE_AGENCIA,EE_DVAGE,EE_CONTA,EE_DVCTA,EE_OPER'
            }
        })
    }

    comboGrupoProduto() {
        return http.get('protheus/grupoproduto', {
            params: {
                colunas: 'BM_GRUPO,BM_DESC',
                order: 'BM_GRUPO'
            }
        })
    }

    comboClasseProduto() {
            return http.get('protheus/classeproduto', {
                params: {
                    colunas: 'Z4_CODIGO,Z4_DESC,R_E_C_N_O_',
                    order: 'Z4_DESC'
                }
            })
    }

    comboComprador() {
        return http.get('protheus/comprador', {
            params: {
                colunas: 'Y1_FILIAL,Y1_COD,Y1_NOME,R_E_C_N_O_',
                order: 'Y1_NOME'
            }
        })
    }

    comboUsuarios() {
        return http.get('usuario', {
            params: {
                colunas: 'idusuario,nome,username,setor,idsetor'
            }
        })
    }

    comboTipoProduto() {
        return http.get('protheus/tabelagenerica', {
            params: {
                filtro: '[["X5_TABELA","=","02"]]',
                colunas: 'X5_CHAVE,X5_DESCRI'
            }
        })
    }

    comboLicitaProdutos() {
        return http.get('licitacoes/produtos', {
            params: {
                colunas: 'id,codigo,descricao'
            }
        })
    }

    somenteNumeros(val) {
        if (val) {
            return val.replace(/[^\d]+/g,'')
        }
        return val
    }

    comboProdutosLicitacoes(){
        return http.get('licitacoes/produtos', {
            params:{
                colunas: "codigo,descricao,compra,grupo,mc",
                order: "descricao"
            }
        })
    }

    comboUnidadesMedida(){
        return http.get('protheus/unidmedidas', {
            params:{
                colunas: "AH_FILIAL,AH_UNIMED,AH_DESCPO,R_E_C_N_O_",
                order: "AH_DESCPO"
            }
        })
    }

    comboSubClasseProduto(){
        return http.get('protheus/subclasseproduto', {
            params:{
                colunas: "Z5_CODIGO,Z5_DESC,R_E_C_N_O_",
                order: "Z5_DESC"
            }
        })
    }
    /** CRUD Tabelas genéricas */

    getTabGenerica(tabela, idrelacionado = null, filhos = false){
        let filtro = []
        filtro.push('["tabela","=","'+tabela+'"]')
        filtro.push('["cabecalho","=","0"]')

        if (idrelacionado && idrelacionado != undefined) {
            filtro.push('["idrelacionado","=","'+idrelacionado+'"]')
        }

        return http.get('sistema/tabelagenerica', {
            params:{
                filtro: '[' + filtro.join(',') + ']',
                with: filhos ? 'filhos' : ''
            }
        })
    }

    newTabGenerica(tabela, dados){
        dados.tabela = tabela
        dados.cabecalho = false
        return http.post('sistema/tabelagenerica', dados)
    }

    editTabGenerica(id, dados) {
        return http.put('sistema/tabelagenerica/' + id, dados)
    }

    deleteTabGenerica(id){
        return http.delete('sistema/tabelagenerica/' + id)
    }

    postChild(idorigem, iddestino) {
        return http.post('sistema/tabelagenerica/filhos', {
            idorigem: idorigem,
            iddestino: iddestino
        })
    }

    deleteChild(idorigem, iddestino) {
        return http.delete('sistema/tabelagenerica/filhos', {
            params: {
                idorigem: idorigem,
                iddestino: iddestino
            }
        })
    }



    //

    getParametros() {
        return http.get('sistema/parametros');
    }

    editParametro(id, valor) {
        return http.put('sistema/parametros/' + id, {
            valor: valor
        });
    }

    getVisitantes(tipo = null, tela = null) {
        let filtro = []
        if (tipo) {
            filtro.push('["tipo","=","'+ tipo +'"]')
        }
        if (tela) {
            filtro.push('["tela","=","'+ tela +'"]')
        }
        return http.get('geral/visitantes', {
            params: {
                filtro: filtro,
                with: 'empresa'
            }
        })
    }

    postVisitante(dados) {
        const form = new FormData;
        form.append('nome', dados.nome);
        form.append('arquivo', dados.arquivo)
        form.append('apelido', dados.apelido || null)
        form.append('tipo', dados.tipo)
        if (dados.idempresa) {
            form.append('idempresa', dados.idempresa || null)
        }
        return http.post('geral/visitantes', form, {
            headers: {'Content-Type': 'multipart/form-data' },
            responseType: 'arraybuffer'
        })
    }

    putVisitante(dados, id) {
        const form = new FormData;
        form.append('nome', dados.nome);
        if (dados.arquivo) {
            form.append('arquivo', dados.arquivo)
        }
        form.append('tela', Number(dados.tela))
        form.append('apelido', dados.apelido || null)
        form.append('_method', 'PUT')
        return http.post('geral/visitantes/' + id, form, {
            headers: {'Content-Type': 'multipart/form-data' },
            responseType: 'arraybuffer'
        })
    }

    deleteVisitante(id) {
        return http.delete('geral/visitantes/' + id)
    }

    aplicarVisitantes(dados) {
        return http.post('geral/visitantes/aplicartela', dados)
    }

    /** FIM CRUD Tabelas Genéricas */
}

export default new HelpersService;
