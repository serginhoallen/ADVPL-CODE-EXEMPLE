import ProdutosDatagrid from '@/views/compras/ProdutosDatagrid.vue'
import DemandaProdutos from '@/views/compras/DemandaProdutos.vue'
import Precificador from '@/views/compras/Precificador.vue'
import ParametrosEnvioNF from '@/views/compras/ParametrosEnvioNF'
import PredicaoCompra from '@/views/compras/PredicaoCompra'
import ItensColocados from '@/views/compras/ItensColocados'
import CompradorFornecedor from '@/views/compras/CompradorFornecedor'

const routesCompras = [
    {
        path: '/compras/produtos',
        name: 'Datagrid de Produtos',
        component: ProdutosDatagrid,
        props: {can: "compras_produtos"}
    },
    {
        path: '/compras/demandas',
        name: 'Previsão de Demanda',
        component: DemandaProdutos,
        props: {can: "demanda_produtos"}
    },
    {
        path: '/compras/parametrosenvionf',
        name: 'Parametros Relatório de NF',
        component: ParametrosEnvioNF,
        props: {can: "compras_parametrosenvionf"}
    },
    {
        path: '/compras/precificador',
        name: 'Precificador',
        component: Precificador,
        props: {can: "compras_precificador"}
    },
    {
        path: '/compras/predicaocompra',
        name: 'Predição de Compra',
        component: PredicaoCompra,
        props: {can: 'compras_predicaocompra'}
    },
    {
        path: '/compras/itenscolocados',
        name: 'Itens Colocados',
        component: ItensColocados,
        props: {can: 'compras_itenscolocados'}
    },
    {
        path: '/compras/compradorfornecedor',
        name: 'Comprador x Fornecedor',
        component: CompradorFornecedor,
        props: {can: 'compras_compradorfornecedor'}
    }
]

const menuCompras = {
    icone: 'mdi-cart-arrow-down',
    titulo: 'Compras',
    can: 'compras',
    submenus: [
        {
            icone: 'mdi-cube',
            titulo: 'Produtos',
            destino: '/compras/produtos',
            can: 'compras_produtos'
        },
        {
            icone: 'mdi-cube',
            titulo: 'Precificador',
            destino: '/compras/precificador',
            can: 'compras_precificador'
        },
        {
            icone: 'mdi-cube-scan',
            titulo: 'Demanda Produtos',
            destino: '/compras/demandas',
            can: 'demanda_produtos'
        },
        {
            icone: 'mdi-cube-scan',
            titulo: 'Parametros Relatório de NF',
            destino: '/compras/parametrosenvionf',
            can: 'compras_parametrosenvionf'
        },
        {
            icone: 'mdi-google-analytics',
            titulo: 'Predição de Compra',
            destino: '/compras/predicaocompra',
            can: 'compras_predicaocompra'
        },
        {
            icone: 'mdi-cube-scan',
            titulo: 'Itens Colocados',
            destino: '/compras/itenscolocados',
            can: 'compras_itenscolocados'
        },
        {
            icone: 'mdi-relation-one-or-many-to-one',
            titulo: 'Comprador x Fornecedor',
            destino: '/compras/compradorfornecedor',
            can: 'compras_compradorfornecedor'
        }
    ]
}

export { routesCompras, menuCompras }