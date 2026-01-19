import http from '@/plugins/axios';

class AuthService {
    /**
     * Faz o login via API e retorna o token de acesso
     * @param {*} login 
     * @param {*} senha 
     */
    login(login, senha) {
        return http.post('/auth/login', {
            username: login,
            password: senha
        });
    }

    isAuthenticated(){
        let now = new Date();
        if(!localStorage.getItem('expires_date')) return false
        return localStorage.getItem('expires_date') < now.getTime() ? false : true;         
    }
    /**
     * Busca os dados do usuário logado
     */
    dadosUsuario() {
        return http.post('/auth/me');
    }

    /**
     * Busca permissoes do usuario
     */
    permissoes(idusuario) {
        return http.get('/permissoes/usuarios/' + idusuario);
    }
}

export default new AuthService;