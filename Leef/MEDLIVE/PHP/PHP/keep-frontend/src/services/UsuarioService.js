import http from '@/plugins/axios';

class UsuarioService {
    /**
     * Atualiza dados do usuário logado
     */
    editar(dados) {
        dados.append('_method', 'PUT')
        return http.post('/usuario/atualizar', dados, {
            headers: { 'Content-Type': 'multipart/form-data' }
        })
    }
    updateFoto(id, dados) {   
        dados.append('_method', 'PUT')    
        return http.post('/permissoes/usuarios/' + id, dados, {
            headers: { 'Content-Type': 'multipart/form-data' }
        })
    }
    deletaUsuario(id){
        return http.delete('auth/delete/' + id)
    }
    insereUsuario(dados){
        return http.post('auth/register', dados)   
    }
    listaAgendamentos(){
        return http.get('usuario/agendamentos')
    }
    editaAgendamento(id, dados){
        return http.put('usuario/agendamentos/' + id, dados)
    }
    insereAgendamento(dados){
        return http.post('usuario/agendamentos', dados)
    }
    deletaAgendamento(id){
        return http.delete('usuario/agendamentos/' + id)
    }

    getSistemas(idusuario = null, password = null){
        if (!password) {
            return http.get('usuario/sistemas', {
                params: {
                    filtro: '[["idusuario","=",'+idusuario+']]',
                    with: '["sistema","usuario_keep"]'
                }
            })
        } else {
            return http.post('usuario/sistemas/decrypted', {
                filtro: idusuario ? '[["idusuario","=",'+idusuario+']]' : '[]',
                with: '["sistema","usuario_keep"]',
                password: password
            })
        }
    }

    addSistema(dados){
        return http.post('usuario/sistemas', dados)
    }

    updateSistema(id, dados){
        return http.put('usuario/sistemas/' + id, dados)
    }

    deleteSistema(id){
        return http.delete('usuario/sistemas/' + id)
    }
}

export default new UsuarioService;