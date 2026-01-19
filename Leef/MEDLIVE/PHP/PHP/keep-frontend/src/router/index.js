import Vue from 'vue'
import store from '../store/index.js'
import VueRouter from 'vue-router'
import Login from '../views/auth/Login.vue'
import Home from '../views/Home.vue'
import AuthService from '../services/AuthService.js'
import CadastroAtivos from '@/views/ti/CadastroAtivos.vue'
import Balanco from '@/views/ti/Balanco.vue'
import GeradorAssinatura from '@/views/ti/GeradorAssinatura.vue'
import ImportaAnvisa from '@/views/integracoes/ImportaAnvisa.vue'
import ImportaLicitasys from '@/views/licitacoes/ImportaLicitasys.vue'
import Cotacao from '@/views/licitacoes/Cotacao.vue'
import ZipaProdutosProposta from '@/views/licitacoes/ZipaProdutosProposta'
import FaturamentoPendente from '@/views/licitacoes/FaturamentoPendente'
import GestaoOrcamentaria from '@/views/financeiro/GestaoOrcamentaria.vue'
import Despesas from '@/views/financeiro/Despesas.vue'
import ResponsaveisContaContabil from '@/views/financeiro/ResponsaveisContaContabil.vue'
import ImpressaoDanfe from '@/views/fiscal/ImpressaoDanfe'
import ImpressaoNFEntrada from '@/views/fiscal/ImpressaoNFEntrada'
import Contratos from '@/views/licitacoes/Contratos'
import ContratosDashboard from '@/views/licitacoes/ContratosDashboard'
import AjusteEstoque from '@/views/fiscal/AjusteEstoque'
import AjusteEstoqueAnalitico from '@/views/fiscal/AjusteEstoqueAnalitico'
import ManutencaoProdutos from "@/views/licitacoes/ManutencaoProdutos";
import EditarCotacao from "@/views/licitacoes/EditarCotacao";
import PreferenciaLicita from '@/views/licitacoes/PreferenciaLicita'
import ManutencaoTabelas from '@/views/ti/ManutencaoTabelas'
import GerenciadorDemandas from '@/views/ti/demandas/GerenciadorDemandas'
import SequenciadorDemandas from '@/views/ti/demandas/SequenciadorDemandas'
import EstoquesVirtuais from '@/views/analises/EstoquesVirtuais'
import TelaBoasVindas from '@/views/ti/TelaBoasVindas'

import { routesAnalises } from '@/views/analises'
import { routesAdmin } from '@/views/usuarios'
import { routesCompras } from '@/views/compras'
import { routesSAC } from '@/views/sac'
import { routesLogistica } from '@/views/logistica'
import { routesConsultas } from '@/views/consultas'
import { routesComercial } from '@/views/comercial'
import { routesFormularios } from '@/views/formularios'

Vue.use(VueRouter)

const routes = [
    {
        path: '/login',
        name: 'Login',
        component: Login,
        props: {can: ''}
    },
    {
        path: '/',
        name: 'Home',
        component: Home,
        props: {can: ''}
    },
    ...routesAdmin,
    ...routesCompras,
    ...routesConsultas,
    ...routesSAC,
    ...routesLogistica,
    ...routesComercial,
    ...routesFormularios,
    {
        path: '/financeiro/responsaveiscontas',
        name: 'Responsáveis por Conta Contábil',
        component: ResponsaveisContaContabil,
        props: {can: "financeiro_responsaveis_contas"}
    },
    
    {
        path: '/ti/cadastroativos',
        name: 'Cadastro de Ativos',
        component: CadastroAtivos,
        props: {can: "ti_cadastroativos"}
    },
    {
        path: '/ti/gerarassinatura',
        name: 'Gerador de Assinatura',
        component: GeradorAssinatura,
        props: {can: ''}
    },
    {
        path: '/ti/balanco',
        name: 'Balanço TI',
        component: Balanco,
        props: {can: 'ti_balanco'}
    },
    {
        path: '/integracoes/importacaoanvisa',
        name: 'Importação Anvisa',
        component: ImportaAnvisa,
        props: {can: 'integracoes_importacaoanvisa'}
    },
    {
        path: '/licitacoes/uploadproposta',
        name: 'Upload Proposta',
        component: ZipaProdutosProposta,
        props: {can: 'licitacoes_uploadproposta'}
    },
    {
        path: '/licitacoes/faturamentopendente',
        name: 'Faturamento Pendente',
        component: FaturamentoPendente,
        props: {can: 'licitacoes_faturamentopendente'}
    },
    {
        path: '/licitacoes/contratos',
        name: 'Contratos',
        component: Contratos,
        props: {can: 'licitacoes_contratos'}
    },
    {
        path: '/licitacoes/contratos/:id',
        name: 'Dashboard Contrato',
        component: ContratosDashboard,
        props: {can: "licitacoes_contratos"}
    },
    {
        path: '/licitacoes/importacaolicitasys',
        name: 'Importações LicitaSys',
        component: ImportaLicitasys,
        props: {can: "licitacoes_importacaolicitasys"}
    },
    {
        path: '/licitacoes/cotacao',
        name: 'Cotações LicitaSys',
        component: Cotacao,
        props: {can: "licitacoes_cotacao"}
    },
    {
        path: '/licitacoes/manutencaoprodutos',
        name: 'Manutenção de Produtos',
        component: ManutencaoProdutos,
        props: {can: "licitacoes_manutencaoprodutos"}
    },
    {
        path: '/licitacoes/cotacaomedlive',
        name: 'Cotações Medlive',
        component: EditarCotacao,
        props: {can: "licitacoes_cotacaomedlive"}
    },
    {
        path: '/licitacoes/preferencialicita',
        name: 'Preferências Licitação',
        component: PreferenciaLicita,
        props: {can: "licitacoes_preferencialicita"}
    },
    ...routesAnalises,
    {
        path: '/financeiro/gestaoorcamentaria',
        name: 'Gestão Orçamentária',
        component: GestaoOrcamentaria,
        props: {can: 'financeiro_gestaoorcamentaria'}
    },
    {
        path: '/financeiro/despesas',
        name: 'Lançamento Despesas',
        component: Despesas,
        props: { can: 'financeiro_despesas' }
    },
    {
        path: '/fiscal/impressaodanfe',
        name: 'Impressão de DANFE',
        component: ImpressaoDanfe,
        props: {can: 'fiscal_impressaodanfe'}
    },
    {
        path: '/fiscal/ajusteestoque',
        name: 'Ajuste de Estoque',
        component: AjusteEstoque,
        props: {can: 'fiscal_ajusteestoque'}
    },
    {
        path: '/fiscal/ajusteestoque/analitico/:id',
        name: 'Ajuste Estoque',
        component: AjusteEstoqueAnalitico,
        props: {can: 'fiscal_ajusteestoque'}
    },
    {
        path: '/fiscal/impressaonfentrada',
        name: 'Impressão NF Entrada',
        component: ImpressaoNFEntrada,
        props: {can: 'fiscal_impressaonfentrada'}
    },
    {
        path: '/ti/manutencaotabelas',
        name: 'Manutenção de Tabelas',
        component: ManutencaoTabelas,
        props: {can: 'ti_manutencaotabelas'}
    },
    {
        path: '/ti/gerenciadordemandas',
        name: 'Gerenciador de Demandas',
        component: GerenciadorDemandas,
        props: {can: 'ti_gerenciadordemandas'}
    },
    {
        path: '/ti/sequenciadrodemandas',
        name: 'Organizador de Demandas',
        component: SequenciadorDemandas,
        props: {can: ''}
    },
    {
        path: '/analisesbi/estoquesvirtuais',
        name: 'Estoques Virtuais',
        component: EstoquesVirtuais,
        props: {can: 'analises_estoquesvirtuais'}
    },
    {
        path: '/ti/telaboasvindas',
        name: 'Tela de Boas Vindas',
        component: TelaBoasVindas,
        props: {can: 'ti_telaboasvindas'}
    }, 
]

const router = new VueRouter({
    mode: 'history',
    base: process.env.BASE_URL,
    routes
})

router.beforeEach((to, from, next) => {
    store.commit('changeNavName', to.name)
    store.commit('setRoute', to.matched[0].props.default.can)
    document.title = "Keep | " + to.name
    if (to.name !== 'Login' && AuthService.isAuthenticated() == false) {
        next({name: 'Login'})
    }
    if (!store.getters.canRoute) {
        next({name: 'Home'})
    } else next()

})


export default router
