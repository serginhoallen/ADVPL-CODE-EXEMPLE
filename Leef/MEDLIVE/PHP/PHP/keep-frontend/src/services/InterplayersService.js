import http from '@/plugins/axios';

class InterplayersService {
    getOrders() {
        return http.get('interplayers/ordens')
    }

    showOrder(id) {
        return http.get('interplayers/ordens/' + id)
    }

    downloadOrders() {
        return http.get('interplayers/importar')
    }

    gerarcotacao(dados) {
        return http.post('interplayers/gerarcotacao', dados)
    }

    naoAtender(idpedido, reason) {
        return http.post('interplayers/naoatender', {
            idpedido: idpedido,
            reason: reason
        })
    }

    cancelar(idpedido, itens) {
        return http.post('interplayers/cancelar', {
            idpedido: idpedido,
            itens: itens
        })
    }
    
}

export default new InterplayersService;