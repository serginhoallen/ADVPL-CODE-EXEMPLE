import AnaliseRH from '@/views/analises/AnaliseRH'
import AnaliseEstoque  from '@/views/analises/AnaliseEstoque'
import AnaliseBancoHoras  from '@/views/analises/AnaliseBancoHoras'
import AnaliseFluxoCaixa  from '@/views/analises/AnaliseFluxoCaixa'
import AnaliseBloqueioCredito  from '@/views/analises/AnaliseBloqueioCredito'
import AnaliseContasPagar from  '@/views/analises/AnaliseContasPagar'
import AnaliseContasReceber from  '@/views/analises/AnaliseContasReceber'
import Picking from '@/views/analises/Picking'
import AnaliseSAC from '@/views/analises/AnaliseSAC'
import BonificacaoLogistica from '@/views/analises/BonificacaoLogistica'
import TabelaCmedAnvisa from '@/views/analises/TabelaCmedAnvisa'
import AnaliseMovimentacoesAjustes from '@/views/analises/AnaliseMovimentacoesAjustes'
import AnaliseChamados from '@/views/analises/AnaliseChamados'
import LancamentosContabeis from '@/views/analises/LancamentosContabeis'
import CampanhaBicicletas from '@/views/analises/CampanhaBicicletas'

const routesAnalises = [
    {
        path: '/analisesbi/analiserh',
        name: 'Análise RH',
        component: AnaliseRH,
        props: {can: 'analises_rh'}
    },
    {
        path: '/analisesbi/analiseestoque',
        name: 'Análise Estoque',
        component: AnaliseEstoque,
        props: {can: 'analises_estoque'}
    },
    {
        path: '/analisesbi/analisebancohoras',
        name: 'Análise Banco de Horas',
        component: AnaliseBancoHoras,
        props: {can: 'analises_bancohoras'}
    },
    {
        path: '/analisesbi/analisefluxocaixadireto',
        name: 'Análise Fluxo de Caixa',
        component: AnaliseFluxoCaixa,
        props: {can: 'analises_fluxocaixadireto'}
    },
    {
        path: '/analisesbi/analisecontaspagar',
        name: 'Análise Contas a Pagar',
        component: AnaliseContasPagar,
        props: {can: 'analises_contaspagar'}
    },
    {
        path: '/analisesbi/contasreceber',
        name: 'Análise Contas a Receber',
        component: AnaliseContasReceber,
        props: {can: 'analises_contasreceber'}
    },
    {
        path: '/analisesbi/picking',
        name: 'Análise Picking',
        component: Picking,
        props: {can: 'analises_picking'}
    },
    {
        path: '/analisesbi/sac',
        name: 'Análise SAC',
        component: AnaliseSAC,
        props: {can: 'analises_sac'}
    },
    {
        path: '/analisesbi/bonificacaologistica',
        name: 'Análise Bonificação Logística',
        component: BonificacaoLogistica,
        props: {can: 'analises_bonificacaologistica'}
    },
    {
        path: '/analisesbi/bloqueiocredito',
        name: 'Análise Bloqueio Crédito',
        component: AnaliseBloqueioCredito,
        props: {can: 'analises_bloqueiocredito'}
    },
    {
        path: '/analisesbi/tabelacmed',
        name: 'Tabela CMED',
        component: TabelaCmedAnvisa,
        props: {can: 'analises_tabelacmed'}
    },
    {
        path: '/analisesbi/movimentacoesajustes',
        name: 'Análise Movimentacoes Ajustes',
        component: AnaliseMovimentacoesAjustes,
        props: {can: 'analises_movimentacoesajustes'}
    },
    {
        path: '/analisesbi/chamadosti',
        name: 'Chamados TI',
        component: AnaliseChamados,
        props: {can: 'analises_chamadosti'}
    },
    {
        path: '/analisesbi/lancamentoscontabeis',
        name: 'Lancamentos Contabeis',
        component: LancamentosContabeis,
        props: {can: 'analises_lancamentoscontabeis'}
    },
    {
        path: '/analisesbi/campanhabicicletas',
        name: 'Campanha Bicicletas',
        component: CampanhaBicicletas,
        props: {can: 'analises_campanhabicicletas'}
    },
]

const menuAnalises = {
    icone: 'mdi-google-analytics',
    titulo: 'Análises BI',
    can: 'analises',
    submenus: [
        {
            icone: 'mdi-briefcase-account',
            titulo: 'RH',
            destino: '/analisesbi/analiserh',
            can: 'analises_rh'
        },
        {
            icone: 'mdi-package-variant-closed',
            titulo: 'Estoque',
            destino: '/analisesbi/analiseestoque',
            can: 'analises_estoque'
        },
        {
            icone: 'mdi-account-clock',
            titulo: 'Banco de Horas',
            destino: '/analisesbi/analisebancohoras',
            can: 'analises_bancohoras'
        },
        {
            icone: 'mdi-cash-refund',
            titulo: 'Fluxo de Caixa Direto',
            destino: '/analisesbi/analisefluxocaixadireto',
            can: 'analises_fluxocaixadireto'
        },
        {
            icone: 'mdi-credit-card-clock-outline',
            titulo: 'Contas a Pagar',
            destino: '/analisesbi/analisecontaspagar',
            can: 'analises_contaspagar'
        },
        {
            icone: 'mdi-cash-plus',
            titulo: 'Contas a Receber',
            destino: '/analisesbi/contasreceber',
            can: 'analises_contasreceber'
        },
        {
            icone: 'mdi-virtual-reality',
            titulo: 'Estoques Virtuais',
            destino: '/analisesbi/estoquesvirtuais',
            can: 'analises_estoquesvirtuais'
        },
        {
            icone: 'mdi-cube-send',
            titulo: 'Picking',
            destino: '/analisesbi/picking',
            can: 'analises_picking'
        },
        {
            icone: 'mdi-cube-send',
            titulo: 'SAC',
            destino: '/analisesbi/sac',
            can: 'analises_sac'
        },
        {
            icone: 'mdi-cube-send',
            titulo: 'Bonificação Logística',
            destino: '/analisesbi/bonificacaologistica',
            can: 'analises_bonificacaologistica'
        },
        {
            icone: 'mdi-cube-send',
            titulo: 'Bloqueio de Crédito',
            destino: '/analisesbi/bloqueiocredito',
            can: 'analises_bloqueiocredito'
        },
        {
            icone: 'mdi-cube-send',
            titulo: 'Tabela CMED',
            destino: '/analisesbi/tabelacmed',
            can: 'analises_tabelacmed'
        },
        {
            icone: 'mdi-cube-send',
            titulo: 'Análise Movimentacoes Ajustes',
            destino: '/analisesbi/movimentacoesajustes',
            can: 'analises_movimentacoesajustes'
        },
        {
            icone: 'mdi-cube-send',
            titulo: 'Chamados TI',
            destino: '/analisesbi/chamadosti',
            can: 'analises_chamadosti'
        },
        {
            icone: 'mdi-cube-send',
            titulo: 'Lancamentos Contabeis',
            destino: '/analisesbi/lacamentoscontabeis',
            can: 'analises_lancamentoscontabeis'
        },
        {
            icone: 'mdi-cube-send',
            titulo: 'Campanha Bicicletas',
            destino: '/analisesbi/campanhabicicletas',
            can: 'analises_campanhabicicletas'
        }
    ]
}


export { routesAnalises, menuAnalises }
