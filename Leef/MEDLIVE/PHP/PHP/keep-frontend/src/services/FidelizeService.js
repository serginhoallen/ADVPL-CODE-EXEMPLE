import http from '@/plugins/axios';

class FidelizeService {
    getOrders() {
        return http.get('fidelize/ordens')
    }

    showOrder(id) {
        return http.get('fidelize/ordens/' + id)
    }

    downloadOrders() {
        return http.get('fidelize/importar')
    }

    gerarcotacao(dados) {
        return http.post('fidelize/gerarcotacao', dados)
    }

    naoAtender(idpedido, reason) {
        return http.post('fidelize/naoatender', {
            idpedido: idpedido,
            reason: reason
        })
    }

    cancelar(idpedido) {
        return http.post('fidelize/cancelar', {
            idpedido: idpedido
        })
    }
    
}

export default new FidelizeService;