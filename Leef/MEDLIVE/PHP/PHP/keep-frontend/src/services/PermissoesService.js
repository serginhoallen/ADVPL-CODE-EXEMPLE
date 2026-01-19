import http from '@/plugins/axios';

class PermissoesService {
    /**
     * Listar usuarios
     */
    getUsuarios() {
        return http.get('/permissoes/usuarios')
    }

    getGestores() {
        return http.get('/permissoes/usuarios', {
            params: {
                somenteGestor: true
            }
        })
    }

    getPermUsuario(id) {
        return http.get('/permissoes/usuarios/' + id)
    }

    getPermissoes() {
        return http.get('/permissoes')
    }

    setPermissao(idUser, idPerm){
        return http.post('/permissoes/usuarios', {
            idusuario: idUser,
            idpermissao: idPerm
        })
    }
 
    deletePermissao(idUser, idPerm){
        return http.delete('/permissoes/usuarios', {
            params: {
                idusuario: idUser,
                idpermissao: idPerm
            }
        })
    }

    updateUser(id, body) {
        const form = new FormData
        form.append('_method', 'PUT')
        form.append('idusuario', body.idusuario)
        form.append('nome', body.nome)
        form.append('username', body.username)
        form.append('telefone', body.telefone)
        form.append('cargo', body.cargo)
        form.append('email', body.email)
        form.append('setor', body.setor)
        form.append('ramal', body.ramal)
        form.append('vendedor', body.vendedor) 
        form.append('idsetor', body.idsetor) 
        form.append('nivel', body.nivel)
        form.append('admin', body.admin)
        form.append('adminDespesas', body.adminDespesas)
        if (body.password && body.password != '') {
            form.append('password', body.password) 
        }               
        return http.post('/permissoes/usuarios/' + id, form, {
            headers: { 'Content-Type': 'multipart/form-data' }
        })
    }
}

export default new PermissoesService;
