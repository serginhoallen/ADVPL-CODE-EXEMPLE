import http from '@/plugins/axios';

class PharmalinkService {
    lista(page, perpage, filter, order) {
        return http.get('pharmalink/pedidos', {
            params: {
                page: page,
                perpage: perpage,
                filtro: filter,
                order: order
            }
        })
    }

    showPedido(id) {
        return http.get('pharmalink/itens/' + id)
    }

    naoAtender(id, motivo) {
        return http.post('pharmalink/naoatender', {
            idpedido: id,
            motivo: motivo
        })
    }

    atender(dados) {
        return http.post('pharmalink/atender', dados)
    }
}

export default new PharmalinkService