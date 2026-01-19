import CRMMedlive from '@/views/comercial/dashboard_vendas/DashboardVendas'
import CadastroNucleos from '@/views/comercial/CadastroNucleos.vue'
import CadastroMetas from '@/views/comercial/CadastroMetas.vue'
import CadastroEspecialidades from '@/views/comercial/CadastroEspecialidades.vue'
import Cliente from '@/views/comercial/Cliente.vue'
import FichaCliente from '@/views/comercial/FichaCliente.vue'
import CarteiraClientes from '@/views/comercial/CarteiraClientes.vue'
import Recorrencias from '@/views/comercial/Recorrencias.vue'
import Prospeccao from '@/views/comercial/Prospeccao.vue'
import ProspeccaoAnalitico from '@/views/comercial/ProspeccaoAnalitico.vue'
import ProdutosBionexo from '@/views/comercial/ProdutosBionexo'
import GestaoCarteira from '@/views/comercial/GestaoCarteira'
import PedidosPharmalink from "@/views/comercial/PedidosPharmalink";
import Painel from '@/views/comercial/fidelize/Painel'
import PainelInterplayers from '@/views/comercial/interplayers/Painel'
import AnaliseTrimestre from '@/views/comercial/AnaliseTrimestre'
import NovoPosicao from '@/views/comercial/novoposicao/NovoPosicao'

const routesComercial = [
    {
        path: '/comercial/crm',
        name: 'Comercial CRM',
        component: CRMMedlive,
        props: {can: "comercial_dashvendedor"}
    },
    {
        path: '/comercial/cadastronucleos',
        name: 'Cadastro de Núcleos',
        component: CadastroNucleos,
        props: {can: "cadastros_nucleosvendedor"}
    },
    {
        path: '/comercial/cadastrometas',
        name: 'Cadastro de Metas',
        component: CadastroMetas,
        props: {can: "cadastros_metasnucleo", tipo: 'I'}
    },
    {
        path: '/comercial/cadastrometasexternos',
        name: 'Cadastro de Metas Externos',
        component: CadastroMetas,
        props: {can: "cadastros_metasexternos", tipo: 'E'}
    },
    {
        path: '/comercial/carteiraclientes',
        name: 'Carteira Clientes',
        component: CarteiraClientes,
        props: {can: "comercial_carteiraclientes"}
    },
    {
        path: '/comercial/cliente/:id?',
        name: 'Cliente',
        component: Cliente,
        props: {can: "comercial_carteiraclientes"}
    },
    {
        path: '/comercial/gestaocarteira',
        name: 'Gestão de Carteira',
        component: GestaoCarteira,
        props: {can: "comercial_gestaocarteira"}
    },
    {
        path: '/comercial/cadastroespecialidades',
        name: 'Cadastro de Produtos por Especialidade',
        component: CadastroEspecialidades,
        props: {can: "cadastros_produtoespecialidade"}
    },
    {
        path: '/comercial/recorrencias',
        name: 'Recorrências',
        component: Recorrencias,
        props: {can: "comercial_recorrencias"}
    },
    {
        path: '/comercial/prospeccao',
        name: 'Prospecção',
        component: Prospeccao,
        props: {can: "comercial_prospeccao"}
    },
    {
        path: '/comercial/prospeccaoanalitico/:id',
        name: 'Prospecção Analítico',
        component: ProspeccaoAnalitico,
        props: {can: "comercial_prospeccao"}
    },
    {
        path: '/comercial/fichacliente',
        name: 'Ficha Cliente',
        component: FichaCliente,
        props: {can: "comercial_fichacliente"}
    },
    {
        path: '/comercial/pedidospharmalink',
        name: 'Pedidos Pharmalink',
        component: PedidosPharmalink,
        props: {can: "comercial_pedidospharmalink"}
    },
    {
        path: '/comercial/analisetrimestre',
        name: 'Análise por Trimestre',
        component: AnaliseTrimestre,
        props: {can: "comercial_analisetrimestre"}
    },
    {
        path: '/comercial/expbionexo',
        name: 'Exportação Bionexo',
        component: ProdutosBionexo,
        props: {can: 'comercial_expbionexo'}
    },
    {
        path: '/comercial/pedidosfidelize',
        name: 'Pedidos Fidelize',
        component: Painel,
        props: {can: 'comercial_pedidosfidelize'}
    },
    {
        path: '/comercial/pedidosinterplayers',
        name: 'Pedidos Interplayers',
        component: PainelInterplayers,
        props: {can: 'comercial_pedidosinterplayers'}
    },
    {
        path: '/comercial/novoposicao',
        name: 'Novo Posição',
        component: NovoPosicao,
        props: {can: 'comercial_novoposicao'}
    },
]

const menuComercial = {
    icone: 'mdi-sale',
    titulo: 'Comercial',
    can: 'comercial',
    submenus: [
        {
            icone: 'mdi-chart-pie',
            titulo: 'CRM Medlive',
            destino: '/comercial/crm',
            can: 'comercial_dashvendedor'
        },
        {
            icone: 'mdi-account-network',
            titulo: 'Cadastro Núcleo / Vendedor',
            destino: '/comercial/cadastronucleos',
            can: 'cadastros_nucleosvendedor'
        },
        {
            icone: 'mdi-chart-bell-curve-cumulative',
            titulo: 'Cadastro Metas / Núcleo',
            destino: '/comercial/cadastrometas',
            can: 'cadastros_metasnucleo'
        },
        {
            icone: 'mdi-chart-bell-curve-cumulative',
            titulo: 'Cadastro Metas Externos',
            destino: '/comercial/cadastrometasexternos',
            can: 'cadastros_metasexternos'
        },
        {
            icone: 'mdi-salesforce',
            titulo: 'Cadastro Especialidades',
            destino: '/comercial/cadastroespecialidades',
            can: 'cadastros_produtoespecialidade'
        },
        {
            icone: 'mdi-account-search',
            titulo: 'Carteira Clientes',
            destino: '/comercial/carteiraclientes',
            can: 'comercial_carteiraclientes'
        },
        {
            icone: 'mdi-account-convert',
            titulo: 'Recorrencias',
            destino: '/comercial/recorrencias',
            can: 'comercial_recorrencias'
        },
        {
            icone: 'mdi-account-arrow-left',
            titulo: 'Prospecção',
            destino: '/comercial/prospeccao',
            can: 'comercial_prospeccao'
        },
        {
            icone: 'mdi-clipboard-account',
            titulo: 'Ficha Cliente',
            destino: '/comercial/fichacliente',
            can: 'comercial_fichacliente'
        },
        {
            icone: 'mdi-bio',
            titulo: 'Exportação Bionexo',
            destino: '/comercial/expbionexo',
            can: 'comercial_expbionexo'
        },
        {
            icone: 'mdi-wallet-outline',
            titulo: 'Gestão de Carteira',
            destino: '/comercial/gestaocarteira',
            can: 'comercial_gestaocarteira'
        },
        {
            icone: 'mdi-cards',
            titulo: 'Pedidos Pharmalink',
            destino: '/comercial/pedidospharmalink',
            can: 'comercial_pedidospharmalink'
        },
        {
            icone: 'mdi-set-merge',
            titulo: 'Pedidos Fidelize',
            destino: '/comercial/pedidosfidelize',
            can: 'comercial_pedidosfidelize'
        },
        {
            icone: 'mdi-cube',
            titulo: 'Análise por Trimestre',
            destino: '/comercial/analisetrimestre',
            can: 'comercial_analisetrimestre'
        },
        {
            icone: 'mdi-fedora',
            titulo: 'Pedidos Interplayers',
            destino: '/comercial/pedidosinterplayers',
            can: 'comercial_pedidosinterplayers'
        },
        {
            icone: 'mdi-clipboard-flow',
            titulo: 'Novo Posição',
            destino: '/comercial/novoposicao',
            can: 'comercial_novoposicao'
        }
    ]
}


export { routesComercial, menuComercial }