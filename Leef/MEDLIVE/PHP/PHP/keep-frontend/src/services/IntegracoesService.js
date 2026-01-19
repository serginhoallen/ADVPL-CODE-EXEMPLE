import http from '@/plugins/axios';

class IntegracoesService {
    
    importarAnvisa(dados) {
        return http.post('jobs/importaranvisa', dados, {
            headers: { 'Content-Type': 'multipart/form-data' }
        })
    }

    importarCotacaoLicitasys(dados) {
        return http.post('licitacoes/importacotacao', dados, {
            headers: { 'Content-Type': 'multipart/form-data' }
        })
    }
}

export default new IntegracoesService;