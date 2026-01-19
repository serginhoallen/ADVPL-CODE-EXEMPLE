import http from '@/plugins/axios';

class TIService {
    getAtivos(filtros){
        if (!filtros) filtros = ''
        return http.get('ti/ativos', {
            params:{
                filtro: filtros
            }
        })
    }

    editAtivo(id, dados){
        return http.put('ti/ativos/' + parseInt(id), dados)
    }

    newAtivo(params){
        return http.post('ti/ativos', params)
    }

    deleteAtivo(id){
        return http.delete('ti/ativos/' + parseInt(id))
    }

    newAcesso(id, dados){
        dados["idusuario"] = id
        return http.post('ti/acessos', dados)
    }

    setAcesso(id, dados){
        return http.put('ti/acessos/' + id, dados)
    }

    getMarcas(){
        return http.get('ti/ativos', {
            params:{
                groupBy: "marca",
                columns:"marca"
            }
        })
    }

    getModelos(){
        return http.get('ti/ativos', {
            params:{
                groupBy: "modelo",
                columns:"modelo"
            }
        })
    }

    getTipos(){
        return http.get('ti/ativos', {
            params:{
                groupBy: "tipo",
                columns:"tipo"
            }
        })
    }

    getBalanco(){
        return http.get('ti/balanco')
    }

    addBalanco(dados){
        return http.post('ti/balanco', dados)
    }

    updateBalanco(id, dados){
        return http.put('ti/balanco/' + id, dados)
    }

    deleteBalanco(id){
        return http.delete('ti/balanco/' + id)
    }

    getSistemas(){
        return http.get('ti/sistemas')
    }

    addSistema(dados){
        return http.post('ti/sistemas', dados)
    }

    updateSistema(id, dados){
        return http.put('ti/sistemas/' + id, dados)
    }

    deleteSistema(id){
        return http.delete('ti/sistemas/' + id)
    }
    
}

export default new TIService;