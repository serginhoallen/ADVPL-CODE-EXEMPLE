import http from '@/plugins/axios';

class CallService {
    call(number){
        return http.get('/native/chamadas/' + number)
    }
    getActiveCall(){
        return http.get('/native/chamadas/ativa')
    }
    getRamais(){
        return http.get('geral/ramais', {
            params: {
                order: 'setor'
            }
        })
    }
    newRamal(dados){
        return http.post('geral/ramais', dados)
    }
    editRamal(id, dados){
        return http.put('geral/ramais/' + id, dados)
    }
    deleteRamal(id){
        return http.delete('geral/ramais/' + id)
    }
}

export default new CallService;