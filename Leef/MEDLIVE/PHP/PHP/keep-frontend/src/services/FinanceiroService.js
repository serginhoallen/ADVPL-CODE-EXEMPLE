import http from '@/plugins/axios';

class FinanceiroService {
    
    getContasContabeis(page, perpage, filter, order, ano = null, responsaveis = null){
        return http.get('financeiro/orcamentos', {
            params: {                                 
                page: page,
                order: order,
                filtro: filter,
                perpage: perpage,  
                ano: ano,
                responsaveis: responsaveis           
            }
        })
    }
    insereContaContabil(dados){
        return http.post('financeiro/orcamentos', dados)
    }
    updateContaContabil(objeto, dados){
        return http.put('financeiro/orcamentos/' + objeto, dados)
    }
    getResponsavelContas(user){
        return http.get('financeiro/orcamentosresp', {
            params:{
                filtro:'[["idusuario", "="' + ',"' + user + '"]]'
            }
        })
    }
    deleteResponsavelConta(user, conta){
        return http.delete('financeiro/orcamentosresp', {
            params: {
                idusuario: user,
                idccontabil: conta
            }
        })
    }
    addResponsavelConta(user, conta){
        return http.post('financeiro/orcamentosresp', {
            idusuario: user,
            idccontabil: conta
        })
    }
}

export default new FinanceiroService;

