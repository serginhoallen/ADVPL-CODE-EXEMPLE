import Perfil from '@/views/usuarios/Perfil'
import Usuarios from '@/views/usuarios/Usuarios'
import ParametrosSistema from '@/views/settings/Parametros'
import Acessos from '@/views/usuarios/Acessos'
import CadastroRamais from '@/views/settings/CadastroRamais'

const routesAdmin = [
    {
        path: '/perfil',
        name: 'Perfil',
        component: Perfil,
        props: {can: 'access'}
    },
    {
        path: '/admin/usuarios/:id?',
        name: 'Usuários',
        component: Usuarios,
        props: {can: 'administracao_usuarios'}
    },
    {
        path: '/admin/parametros',
        name: 'Parâmetros do Sistema',
        component: ParametrosSistema,
        props: {can: 'administracao_parametros'}
    },
    {
        path: '/admin/acessos',
        name: 'Acessos de Usuário',
        component: Acessos,
        props: {can: 'administracao_acessos'}
    },
    {
        path: '/admin/ramais',
        name: 'Cadastro de Ramais',
        component: CadastroRamais,
        props: {can: 'administracao_ramais'}
    },
]

const menuAdmin = {
    icone: 'mdi-chess-king',
    titulo: 'Administração',
    can: 'administracao',
    submenus: [
        {
            icone: 'mdi-account-group',
            titulo: 'Usuários',
            destino: '/admin/usuarios',
            can: 'administracao_usuarios'
        },
        {
            icone: 'mdi-cogs',
            titulo: 'Parâmetros',
            destino: '/admin/parametros',
            can: 'administracao_parametros'
        },
        {
            icone: 'mdi-phone',
            titulo: 'Cadastro de Ramais',
            destino: '/admin/ramais',
            can: 'administracao_ramais'
        },
        {
            icone: 'mdi-account-cog',
            titulo: 'Acessos de Usuário',
            destino: '/admin/acessos',
            can: 'administracao_acessos'
        }
    ]
}

export { routesAdmin, menuAdmin }