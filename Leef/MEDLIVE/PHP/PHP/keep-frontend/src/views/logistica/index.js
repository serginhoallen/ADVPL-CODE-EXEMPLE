import Monitor from '@/views/logistica/Monitor'
import PosicaoOrdem from '@/views/logistica/PosicaoOrdem'
import Recebimento from '@/views/logistica/Recebimento'
import DivergenciaEstoque from '@/views/logistica/DivergenciaEstoque'
import BloqueioLote from '@/views/logistica/BloqueioLote'
import Enderecamento from '@/views/logistica/Enderecamento'
import AgendaRecebimentos from '@/views/logistica/agenda_recebimentos/AgendaRecebimentos'
import ControleTerceiros from '@/views/logistica/ControleTerceiros'
import ExecucaoPedidos from '@/views/logistica/ExecucaoPedidos'
import ImpressaoEtiqueta from '@/views/logistica/ImpressaoEtiqueta'
import FaturamentoPedidos from '@/views/logistica/FaturamentoPedidos'
import ConsultaEstoque from '@/views/logistica/ConsultaEstoque'
import Kardex from '@/views/logistica/Kardex'
import EstoquesBloqueadosSpark from '@/views/logistica/EstoquesBloqueadosSpark'
import Romaneios from '@/views/logistica/Romaneios'

const routesLogistica = [
    {
        path: '/logistica/monitor',
        name: 'Monitor de Pedidos',
        component: Monitor,
        props: {can: 'logistica_monitor'}
    },
    {
        path: '/logistica/posicaoordem',
        name: 'Monitor de Ordens',
        component: PosicaoOrdem,
        props: {can: 'logistica_posicaoordem'}
    },
    {
        path: '/logistica/controleterceiros',
        name: 'Controle Terceiros',
        component: ControleTerceiros,
        props: {can: 'logistica_controleterceiros'}
    },
    {
        path: '/logistica/recebimento',
        name: 'Recebimento',
        component: Recebimento,
        props: {can: 'logistica_recebimento'}
    },
    {
        path: '/logistica/divestoques',
        name: 'Estoques Spark/Protheus',
        component: DivergenciaEstoque,
        props: {can: 'logistica_divestoques'}
    },
    {
        path: '/logistica/bloqueiolote',
        name: 'Bloqueio de Lote',
        component: BloqueioLote,
        props: {can: 'logistica_bloqueiolote'}
    },
    {
        path: '/logistica/enderecamentos',
        name: 'Endereçamentos',
        component: Enderecamento,
        props: {can: 'logistica_enderecamentos'}
    },
    {
        path: '/logistica/agendarecebimento',
        name: 'Agenda de Recebimentos',
        component: AgendaRecebimentos,
        props: {can: 'logistica_agendarecebimentos'}
    },
    {
        path: '/logistica/execucaopedidos',
        name: 'Execução de Pedidos WMS',
        component: ExecucaoPedidos,
        props: {can: 'logistica_execucaopedidos'}
    },
    {
        path: '/logistica/impressaoetiqueta',
        name: 'Impressão de Etiquetas',
        component: ImpressaoEtiqueta,
        props: {can: 'logistica_impressaoetiqueta'}
    },
    {
        path: '/logistica/faturamentopedidos',
        name: 'Faturar Pedidos',
        component: FaturamentoPedidos,
        props: {can: 'logistica_faturamentopedidos'}
    },
    {
        path: '/logistica/consultaestoque',
        name: 'Consulta Estoque',
        component: ConsultaEstoque,
        props: {can: 'logistica_consultaestoque'}
    },
    {
        path: '/logistica/kardex',
        name: 'Kardex',
        component: Kardex,
        props: {can: 'logistica_kardex'}
    },
    {
        path: '/logistica/estoqueblqspark',
        name: 'Estoques Bloqueados Spark',
        component: EstoquesBloqueadosSpark,
        props: {can: 'logistica_estoqueblqspark'}
    },
    {
        path: '/logistica/romaneios',
        name: 'Cadastro de Romaneio',
        component: Romaneios,
        props: {can: 'logistica_romaneios'}
    },
]

const menuLogistica = {
    icone: 'mdi-truck-delivery',
    titulo: 'Logística',
    can: 'logistica',
    submenus: [
        {
            icone: 'mdi-monitor',
            titulo: 'Monitor de Pedidos',
            destino: '/logistica/monitor',
            can: 'logistica_monitor'
        },
        {
            icone: 'mdi-bookshelf',
            titulo: 'Monitor de Ordens',
            destino: '/logistica/posicaoordem',
            can: 'logistica_posicaoordem'
        },
        {
            icone: 'mdi-location-enter',
            titulo: 'Recebimento',
            destino: '/logistica/recebimento',
            can: 'logistica_recebimento'
        },
        {
            icone: 'mdi-location-enter',
            titulo: 'Estoques Spark/Protheus',
            destino: '/logistica/divestoques',
            can: 'logistica_divestoques'
        },
        {
            icone: 'mdi-car-brake-alert',
            titulo: 'Estoques bloqueados Spark',
            destino: '/logistica/estoqueblqspark',
            can: 'logistica_estoqueblqspark'
        },
        {
            icone: 'mdi-arrow-horizontal-lock',
            titulo: 'Bloqueio de Lote',
            destino: '/logistica/bloqueiolote',
            can: 'logistica_bloqueiolote'
        },
        {
            icone: 'mdi-location-enter',
            titulo: 'Endereçamentos',
            destino: '/logistica/enderecamentos',
            can: 'logistica_enderecamentos'
        },
        {
            icone: 'mdi-calendar-import',
            titulo: 'Agenda de Recebimentos',
            destino: '/logistica/agendarecebimento',
            can: 'logistica_agendarecebimentos'
        },
        {
            icone: 'mdi-location-enter',
            titulo: 'Controle Terceiros',
            destino: '/logistica/controleterceiros',
            can: 'logistica_controleterceiros'
        },
        {
            icone: 'mdi-page-next',
            titulo: 'Execução de Pedidos WMS',
            destino: '/logistica/execucaopedidos',
            can: 'logistica_execucaopedidos'
        },
        {
            icone: 'mdi-tag-plus',
            titulo: 'Impressão Etiqueta',
            destino: '/logistica/impressaoetiqueta',
            can: 'logistica_impressaoetiqueta'
        },
        {
            icone: 'mdi-currency-usd',
            titulo: 'Faturar Pedidos',
            destino: '/logistica/faturamentopedidos',
            can: 'logistica_faturamentopedidos'
        },
        {
            icone: 'mdi-package-variant-closed',
            titulo: 'Consulta Estoque',
            destino: '/logistica/consultaestoque',
            can: 'logistica_consultaestoque'
        },
        {
            icone: 'mdi-layers-triple-outline',
            titulo: 'Kardex',
            destino: '/logistica/kardex',
            can: 'logistica_kardex'
        },
        {
            icone: 'mdi-layers-triple-outline',
            titulo: 'Cadastro de Romaneio',
            destino: '/logistica/romaneios',
            can: 'logistica_romaneios'
        }
    ]
}


export { routesLogistica, menuLogistica }