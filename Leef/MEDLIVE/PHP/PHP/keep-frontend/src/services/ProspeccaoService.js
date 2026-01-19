import http from '@/plugins/axios';

class ProspeccaoService {
    getProspeccoes(page, itemsPerPage, order, orderDesc, estados,especialidades, status, nome, cidade, cnpj, segmentos, origem, segmento2){
        if(orderDesc) order += '|desc'
        let params = {
            perpage: itemsPerPage,
            page: page,
            order: order,
            custom:"resumoLeitos",
            colunas:"R_E_C_N_O_,US_CGC,US_NREDUZ,US_TEL,US_MUN,US_EST,US_IDKEEP,US_STATUS,US_SATIV2,US_EMAIL,US_CGCMAN"
        }
        if(nome != '' && nome != undefined) params.nome = nome
        if(cidade != '' && cidade != undefined) params.cidade = cidade
        if(cnpj != '' && cnpj != undefined) params.cnpj = cnpj
        let filtro = []
        if(estados != '' && estados != undefined){
            var festados = estados.join(",")
            filtro.push('["US_EST","in","'+festados+'"]')
        }
        if(especialidades != '' && especialidades != undefined){
            var fespecialidades = especialidades.join("|")
            params.custom += ",somenteEspecialidade:" + fespecialidades
        }
        if(status != '' && status != undefined){
            filtro.push('["US_STATUS","=","'+ status +'"]')
        }
        if(origem != '' && origem != undefined){
            filtro.push('["US_ORIGEM","=","'+ origem +'"]')
        }
        if(segmentos != '' && segmentos != undefined){
            const fsegmentos = segmentos.join(",")
            filtro.push('["US_SATIV2","in","'+fsegmentos+'"]')
        }
        if(segmento2 != '' && segmento2 != undefined){
            filtro.push('["US_SATIV","=","'+ segmento2 +'"]')
        }
        params.filtro = '[' + filtro.join(',') + ']'
        return http.get('protheus/prospects', {
            params
        })
    }
    getEspecialidadesDatasus(){
        return http.get('crm/especialidades')
    }

    getDadosEstabelecimento(id){
        return http.get('protheus/prospects/' + id)
    }

    getLeitos(id){
        return http.get('datasus/estabcomplementar', {
            params:{
                custom: 'resumoAgrupado',
                filtro: '["idestabelecimento","=","'+ id +'"]'
            }
        })
    }

    getProdutos(id){
        return http.get('crm/produtosespecialidades', {
            params: {
                custom: 'filtrarEstabelecimento:' + id
            }
        })
    }

    getClasses(){
        return http.get('protheus/tabelagenerica', {
            params:{
                filtro: '[["X5_TABELA","=","02"],["X5_CHAVE","in","SN,SA,ON,NU,MO,MH,MC,HL,DV,GN,ME"]]'
            }
        })
    }

    getInteracoes(id){
        return http.get('crm/interacoesprospects', {
            params:{
                filtro: '["idprospect","=","'+ id +'"]'
            }
        })
    }

    setInteracao(dados, id){
        return http.put('crm/interacoesprospects/' + id , dados)
    }

    newInteracao(params){
        return http.post('crm/interacoesprospects', params)
    }

    getInteracao(id){
        return http.get('crm/interacoesprospects/' + id )
    }


    newLembrete(params) {
        return http.post('usuario/lembretes', params)
    }

    getEstadosProtheus(){
        return http.get('protheus/clientes', {
            params:{
                colunas: 'A1_EST',
                groupby: 'A1_EST',
            }
        })
    }

    getProspect(recno) {
        return http.get('/protheus/prospects/' + recno);
    }

    setProspect(dados, recno) {
        return http.put('/protheus/prospects/' + recno, dados);
    }

    newProspect(dados) {
        return http.post('/protheus/prospects', dados);
    }

    cnpjExiste(cnpj) {
        return http.get('/protheus/prospects', {
            params:{
                colunas: 'R_E_C_N_O_',
                filtro: '[["US_CGC","=","'+ cnpj +'"]]'
            }
        })
    }
}



export default new ProspeccaoService;
