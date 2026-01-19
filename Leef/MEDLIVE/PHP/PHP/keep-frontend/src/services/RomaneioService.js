import http from '@/plugins/axios';

class RomaneioService {
    getAll() {
        return http.get('/logistica/romaneios', {
            params: {
                with: 'itens'
            }
        })
    }

    postRomaneio(data) {
        return http.post('/logistica/romaneios', data)
    }

    postRomaneioItem(data) {
        return http.post('/logistica/romaneiositens', data)
    }

    montaCarga(id) {
        return http.get('/logistica/romaneios/montacarga/' + id)
    }

    desmontaCarga(id) {
        return http.get('/logistica/romaneios/desmontacarga/' + id)
    }

    delItem(id) {
        return http.delete('/logistica/romaneiositens/' + id)
    }

    imprimir(id) {
        return http.get('/logistica/romaneios/imprimir/' + id, {
            responseType: 'arraybuffer'
        })
    }

    deleteRomaneio(id) {
        return http.delete('/logistica/romaneios/' + id)
    }
}

export default new RomaneioService;
