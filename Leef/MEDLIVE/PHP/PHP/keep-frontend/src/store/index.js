import Vue from 'vue'
import Vuex from 'vuex'
import createPersistedState from "vuex-persistedstate";

import Rules from './rules'

import ClienteService from '../services/ClienteService'
import Helpers from '../services/HelpersService'


Vue.use(Vuex)

export default new Vuex.Store({
    state: {
        userProfilePic: localStorage.usuario ? localStorage.usuario.foto : null,
        navName: '',
        usuario: null,
        clientesInativos: [],
        parametros: [],
        route: '',
        permissoes: []
    },
    mutations: {
        changeProfilePic(state, newProfilePic) {
            state.userProfilePic = newProfilePic
        },
        changeNavName(state, newNavName) {
            state.navName = newNavName
        },
        setUser(state, newUser) {
            state.usuario = newUser
        },
        logout() {
            state.userProfilePic = null
            state.navName = null
            state.usuario = null
            state.clientesInativos = []
        },
        setClientesInativos(state, inativos) {
            state.clientesInativos = inativos
        },
        setParametros(state, parametros) {
            state.parametros = parametros
        },
        setPermissoes(state, perms) {
            state.permissoes = perms
        },
        setRoute(state, route) {
            state.route = route
        }
    },
    actions: {
        verificaInativos: ({ commit }) => {
            ClienteService.bloqueios().then(res => {
                commit('setClientesInativos', res.data.dados) 
            })
        },

        loadParametros: ({ commit }) => {
            Helpers.getParametros().then(res => {
                commit('setParametros', res.data.dados)
            })
        }
    },
    getters: {
        bloqueioClienteInativo: state => {
            return state.clientesInativos.length > 0
        },

        isGestor: state => {
            return state.usuario.nivel == 'G'
        },

        isAdmin: state => {
            return (state.usuario.nivel == 'A' || state.usuario.admin == true)
        }, 

        canRoute: state => {
            return state.permissoes.indexOf(state.route)
        }
    },
    modules: {
        rules: Rules
    },
    plugins: [createPersistedState()]
})
