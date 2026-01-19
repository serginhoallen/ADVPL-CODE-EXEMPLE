import http from '@/plugins/axios';
import Helpers from "@/services/HelpersService";

class FichaCLienteService {
    novaFicha(dados) {
        return http.post('crm/fichacliente', dados, {
            headers: {'Content-Type': 'multipart/form-data' }
        })
    }

    pendentes() {
        return http.get('crm/fichacliente/pendentes')
    }

    async ficha(id) {
        const response = await http.get('crm/fichacliente/' + id)
        if (response.status == '200') {
            return response.data.dados
        } else {
            return false
        }
    }

    lista(vendedor = false, checkout = false, segmento = false) {
        let params = { with: 'tracker.usuario' }
        if (vendedor) {
            params.vendedor = vendedor
        }
        if (checkout) {
            params.checkout = true
        }
        if (segmento && segmento != '') {
            params.segmento = segmento
        }
        return http.get('crm/fichacliente', {
            params
        })
    }

    async editaFicha(dados, id) {
        const response = await http.put('crm/fichacliente/' + id, dados)
        return response;
    }

    postInteracao(dados) {
        return http.post('crm/fichaclienteinteracao', dados)
    }

    preparaForm(ficha) {
        let fichaRest = Object.assign({}, ficha)
        fichaRest.cnpjcpf = Helpers.somenteNumeros(ficha.cnpjcpf)
        fichaRest.insc_estadual = Helpers.somenteNumeros(ficha.insc_estadual)
        fichaRest.cep = Helpers.somenteNumeros(ficha.cep)
        fichaRest.fone_cont_com = Helpers.somenteNumeros(ficha.fone_cont_com)
        fichaRest.fone_cont_fin = Helpers.somenteNumeros(ficha.fone_cont_fin)
        fichaRest.dtabertura = fichaRest.dtabertura != '' ? fichaRest.dtabertura.split('/').reverse().join('') : ''
        return fichaRest
    }

    verificarCNPJ(cnpj) {
        return http.get('crm/fichacliente', {
            params: {
                filtro: '["cnpjcpf","=", "' + Helpers.somenteNumeros(cnpj) + '"]'
            }
        })
    }

    deletarFicha(id) {
        return http.delete('crm/fichacliente/' + id)
    }

    downloadDoc(id) {
        return http.get('crm/fichaclientedocumento/' + id, {
            responseType: 'arraybuffer'
        })
    }

    checkoutFicha(id, obs) {
        let params = {}
        if (obs != '' && obs != null) {
            params.observacoes = obs
        }
        return http.get('crm/fichacliente/checkout/' + id, {
            params
        })
    }

    getLeitos(cnpj) {
        return http.get('crm/fichacliente/leitos/' + Helpers.somenteNumeros(cnpj))
    }

    getUltimas() {
        return http.get('crm/fichacliente/ultimas')
    }
}

export default new FichaCLienteService;

