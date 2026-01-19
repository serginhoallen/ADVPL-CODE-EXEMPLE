import http from '@/plugins/axios';
import moment from 'moment'

class DespesasService {
    getDespesas(idusuario = null, status = null, aprovador = null, statusout = null, statusaprov = -1, vencimento = null) {
        let params = { filtro: [], aprovadores: [], aprovadores_status: statusaprov }
        if (idusuario) {
            params.filtro.push(['idusuario', '=', idusuario])
        }
        if (status) {
            params.filtro.push(['status', '=', status])
        }
        if (statusout) {
            params.filtro.push(['status', '<>', statusout])
        }
        if (aprovador) {
            params.aprovadores.push(aprovador)
        }
        if (vencimento) {
            params.filtro.push(['vencimento', 'contains', vencimento])
        }

        params.filtro = JSON.stringify(params.filtro)
        return http.get('financeiro/despesas', {
            params
        })
    }


    postDespesas(dados) {
        return http.post('financeiro/despesas', dados)
    }

    showDespesa(iddespesa) {
        return http.get('financeiro/despesas/${iddespesa}')
    }

    getCCusto(idccusto) {
        return http.get('protheus/ccusto/descricao', {
            params: {
                idccusto: idccusto
            }
        })
    }

    deletaDespesa(idDesp) {
        return http.delete('/financeiro/despesas', {
            params: {
                iddespesa: idDesp
            }
        })
    }

    getNarureza(idnatureza) {
        return http.get('protheus/naturezas/descricao', {
            params: {
                idnatureza: idnatureza
            }
        })
    }

    insereDespesa(dados) {
        return http.post('financeiro/despesas', dados, {
            headers: { 'Content-Type': 'multipart/form-data' }
        })
    }

    atualizaDespesa(id, dados) {
        return http.post('financeiro/despesas/' + id, dados, {
            headers: { 'Content-Type': 'multipart/form-data' }
        })
    }

    aprovarDespesaAprovador(dados) {
        return http.post('financeiro/despesasaprovador', dados, {
            headers: { 'Content-Type': 'multipart/form-data' }
        })
    }

   
    preparaForm(dados) {
        let dadosRest = Object.assign({}, dados)
        
        //dadosRest.cnpjcpf = Helpers.somenteNumeros(ficha.cnpjcpf)
        //fichaRest.insc_estadual = Helpers.somenteNumeros(ficha.insc_estadual)
        //fichaRest.cep = Helpers.somenteNumeros(ficha.cep)
        //fichaRest.fone_cont_com = Helpers.somenteNumeros(ficha.fone_cont_com)
       // fichaRest.fone_cont_fin = Helpers.somenteNumeros(ficha.fone_cont_fin)
       // dadosRest.vencimento = dadosRest.vencimento != '' ? dadosRest.vencimento.split('/').reverse().join('') : ''
        return dadosRest
    }

    deletaAprovador(idAprov) {
        return http.delete('/financeiro/despesasaprovadores', {
            params: {
                id: idAprov
            }
        })
    }

    deletaAnexo(idAnex) {
        return http.delete('/financeiro/despesasanexos', {
            params: {
                id: idAnex
            }
        })
    }

    imprimir(id) {
        return http.get('/financeiro/despesas/imprimir/' + id, {
            responseType: 'arraybuffer'
        })
    }

}

export default new DespesasService;