import http from '@/plugins/axios';

class CotacaoService {
    getCotacoes(idlicitasys, casas = 2, mc = 0){
        let params = {
            colunas:"idlicitasys,licitador,cnpj,uf,numero_edital,prazo_edital,dthr_certame,modalidade,url_site,lote,item,quantidade,codigo_produto,descricao,compra,grupo,mc,icms_venda,valor_minimo",
            casas_decimais: casas,
            mc: mc
        }
        if(idlicitasys != '' && idlicitasys != undefined) params.idlicitasys = idlicitasys
        return http.get('licitacoes/consultacotacao', {params});
    }

    gerarCotacao(casas, itens, credenciados) {
        return http.post('licitacoes/gerarcotacao', {
            decimais: casas,
            itens: itens,
            credenciados: credenciados
        })
    }

    getCotacaoMedlive(idlicitasys) {
        return http.get('licitacoes/cotacaomedlive', {
            params: {
                filtro: JSON.stringify(["idlicitasys","=",idlicitasys])
            }
        })
    }

    recalcularItem(item) {
        return http.post('licitacoes/cotacao/recalcular', item)
    }
}

export default new CotacaoService;
