import Carteira from '@/views/consultas/Carteira'
import Cobranca from '@/views/consultas/Cobranca'
import ConsultaNF from '@/views/consultas/ConsultaNF'
import Contratos from '@/views/consultas/Contratos'
import ControleAnvisa from '@/views/consultas/ControleAnvisa'
import ControleDocumentos from '@/views/consultas/ControleDocumentos'
import CustoMedio from '@/views/consultas/CustoMedio'
import Desbloqueia from '@/views/consultas/Desbloqueia'
import Desempenhador from '@/views/consultas/Desempenhador'
import Desvincula from '@/views/consultas/Desvincula'
import EmpenhosCompletos from '@/views/consultas/EmpenhosCompletos'
import Enderecos from '@/views/consultas/Enderecos'
import FluxoCaixa from '@/views/consultas/FluxoCaixa'
import Fornecedores from '@/views/consultas/Fornecedores'
import Inativos from '@/views/consultas/Inativos'
import Leitos from '@/views/consultas/Leitos'
import LimpaPlaca from '@/views/consultas/LimpaPlaca'
import Nestle from '@/views/consultas/Nestle'
import NovoPosicao from '@/views/consultas/NovoPosicao'
import NovoPosicaoRegra from '@/views/consultas/NovoPosicaoRegra'
import Pedidos from '@/views/consultas/Pedidos'
import PedidosCompra from '@/views/consultas/PedidosCompra'
import PedidosPublico from '@/views/consultas/PedidosPublico'
import PendenteContratos from '@/views/consultas/PendenteContratos'
import PesquisaCliente from '@/views/consultas/PesquisaCliente'
import Precificador from '@/views/consultas/Precificador'
import PrecificadorLite from '@/views/consultas/PrecificadorLite'
import Produtos from '@/views/consultas/Produtos'
import Rastreabilidade from '@/views/consultas/Rastreabilidade'
import Semestre from '@/views/consultas/Semestre'
import UltimosCadastros from '@/views/consultas/UltimosCadastros'
import ValidadeCurta from '@/views/consultas/ValidadeCurta'

const routesConsultas = [
    { path: '/consultas/carteira', name: 'Carteira', component: Carteira, props: {can: "consultas_carteira"} },
    { path: '/consultas/cobranca', name: 'Cobranca', component: Cobranca, props: {can: "consultas_cobranca"} },
    { path: '/consultas/consultanf', name: 'ConsultaNF', component: ConsultaNF, props: {can: "consultas_consultanf"} },
    { path: '/consultas/contratos', name: 'ConsContratos', component: Contratos, props: {can: "consultas_contratos"} },
    { path: '/consultas/controleanvisa', name: 'ControleAnvisa', component: ControleAnvisa, props: {can: "consultas_controleanvisa"} },
    { path: '/consultas/controledocumentos', name: 'ControleDocumentos', component: ControleDocumentos, props: {can: "consultas_controledocumentos"} },
    { path: '/consultas/customedio', name: 'CustoMedio', component: CustoMedio, props: {can: "consultas_customedio"} },
    { path: '/consultas/desbloqueia', name: 'Desbloqueia', component: Desbloqueia, props: {can: "consultas_desbloqueia"} },
    { path: '/consultas/desempenhador', name: 'Desempenhador', component: Desempenhador, props: {can: "consultas_desempenhador"} },
    { path: '/consultas/desvincula', name: 'Desvincula', component: Desvincula, props: {can: "consultas_desvincula"} },
    { path: '/consultas/empenhoscompletos', name: 'EmpenhosCompletos', component: EmpenhosCompletos, props: {can: "consultas_empenhoscompletos"} },
    { path: '/consultas/enderecos', name: 'Enderecos', component: Enderecos, props: {can: "consultas_enderecos"} },
    { path: '/consultas/fluxocaixa', name: 'FluxoCaixa', component: FluxoCaixa, props: {can: "consultas_fluxocaixa"} },
    { path: '/consultas/fornecedores', name: 'Fornecedores', component: Fornecedores, props: {can: "consultas_fornecedores"} },
    { path: '/consultas/inativos', name: 'Inativos', component: Inativos, props: {can: "consultas_inativos"} },
    { path: '/consultas/leitos', name: 'Leitos', component: Leitos, props: {can: "consultas_leitos"} },
    { path: '/consultas/limpaplaca', name: 'LimpaPlaca', component: LimpaPlaca, props: {can: "consultas_limpaplaca"} },
    { path: '/consultas/nestle', name: 'Nestle', component: Nestle, props: {can: "consultas_nestle"} },
    { path: '/consultas/novoposicao', name: 'NovoPosicao', component: NovoPosicao, props: {can: "consultas_novoposicao"} },
    { path: '/consultas/novoposicaoregra', name: 'NovoPosicaoRegra', component: NovoPosicaoRegra, props: {can: "consultas_novoposicaoregra"} },
    { path: '/consultas/pedidos', name: 'Pedidos', component: Pedidos, props: {can: "consultas_pedidos"} },
    { path: '/consultas/pedidoscompra', name: 'PedidosCompra', component: PedidosCompra, props: {can: "consultas_pedidoscompra"} },
    { path: '/consultas/pedidospublico', name: 'PedidosPublico', component: PedidosPublico, props: {can: "consultas_pedidospublico"} },
    { path: '/consultas/pendentecontratos', name: 'PendenteContratos', component: PendenteContratos, props: {can: "consultas_pendentecontratos"} },
    { path: '/consultas/pesquisacliente', name: 'PesquisaCliente', component: PesquisaCliente, props: {can: "consultas_pesquisacliente"} },
    { path: '/consultas/precificador', name: 'ConsPrecificador', component: Precificador, props: {can: "consultas_precificador"} },
    { path: '/consultas/precificadorlite', name: 'PrecificadorLite', component: PrecificadorLite, props: {can: "consultas_precificadorlite"} },
    { path: '/consultas/produtos', name: 'Produtos', component: Produtos, props: {can: "consultas_produtos"} },
    { path: '/consultas/rastreabilidade', name: 'Rastreabilidade', component: Rastreabilidade, props: {can: "consultas_rastreabilidade"} },
    { path: '/consultas/semestre', name: 'Semestre', component: Semestre, props: {can: "consultas_semestre"} },
    { path: '/consultas/ultimoscadastros', name: 'UltimosCadastros', component: UltimosCadastros, props: {can: "consultas_ultimoscadastros"} },
    { path: '/consultas/validadecurta', name: 'ValidadeCurta', component: ValidadeCurta, props: {can: "consultas_validadecurta"} }
]

const menuConsultas = {
    icone: 'mdi-language-php',
    titulo: 'Consultas PHP',
    can: 'consultas',
    submenus: [
        { icone: 'mdi-cube', destino: '/consultas/carteira', titulo: 'Carteira', can: "consultas_carteira" },
        { icone: 'mdi-cube', destino: '/consultas/cobranca', titulo: 'Cobranca', can: "consultas_cobranca" },
        { icone: 'mdi-cube', destino: '/consultas/consultanf', titulo: 'Consulta NF', can: "consultas_consultanf" },
        { icone: 'mdi-cube', destino: '/consultas/contratos', titulo: 'Contratos', can: "consultas_contratos" },
        { icone: 'mdi-cube', destino: '/consultas/controleanvisa', titulo: 'Controle Anvisa', can: "consultas_controleanvisa" },
        { icone: 'mdi-cube', destino: '/consultas/controledocumentos', titulo: 'Controle Documentos', can: "consultas_controledocumentos" },
        { icone: 'mdi-cube', destino: '/consultas/customedio', titulo: 'Custo Medio', can: "consultas_customedio" },
        { icone: 'mdi-cube', destino: '/consultas/desbloqueia', titulo: 'Desbloqueia', can: "consultas_desbloqueia" },
        { icone: 'mdi-cube', destino: '/consultas/desempenhador', titulo: 'Desempenhador', can: "consultas_desempenhador" },
        { icone: 'mdi-cube', destino: '/consultas/desvincula', titulo: 'Desvincula', can: "consultas_desvincula" },
        { icone: 'mdi-cube', destino: '/consultas/empenhoscompletos', titulo: 'Empenhos Completos', can: "consultas_empenhoscompletos" },
        { icone: 'mdi-cube', destino: '/consultas/enderecos', titulo: 'Enderecos', can: "consultas_enderecos" },
        { icone: 'mdi-cube', destino: '/consultas/fluxocaixa', titulo: 'Fluxo de Caixa', can: "consultas_fluxocaixa" },
        { icone: 'mdi-cube', destino: '/consultas/fornecedores', titulo: 'Fornecedores', can: "consultas_fornecedores" },
        { icone: 'mdi-cube', destino: '/consultas/inativos', titulo: 'Inativos', can: "consultas_inativos"},
        { icone: 'mdi-cube', destino: '/consultas/leitos', titulo: 'Leitos', can: "consultas_leitos" },
        { icone: 'mdi-cube', destino: '/consultas/limpaplaca', titulo: 'Limpa Placa', can: "consultas_limpaplaca" },
        { icone: 'mdi-cube', destino: '/consultas/nestle', titulo: 'Nestle', can: "consultas_nestle" },
        { icone: 'mdi-cube', destino: '/consultas/novoposicao', titulo: 'Novo Posicao', can: "consultas_novoposicao" },
        { icone: 'mdi-cube', destino: '/consultas/novoposicaoregra', titulo: 'Novo Posicao Regra', can: "consultas_novoposicaoregra" },
        { icone: 'mdi-cube', destino: '/consultas/pedidos', titulo: 'Pedidos', can: "consultas_pedidos" },
        { icone: 'mdi-cube', destino: '/consultas/pedidoscompra', titulo: 'Pedidos Compra', can: "consultas_pedidoscompra" },
        { icone: 'mdi-cube', destino: '/consultas/pedidospublico', titulo: 'Pedidos Publico', can: "consultas_pedidospublico" },
        { icone: 'mdi-cube', destino: '/consultas/pendentecontratos', titulo: 'Pendente Contratos', can: "consultas_pendentecontratos" },
        { icone: 'mdi-cube', destino: '/consultas/pesquisacliente', titulo: 'Pesquisa Cliente', can: "consultas_pesquisacliente" },
        { icone: 'mdi-cube', destino: '/consultas/precificador', titulo: 'Precificador', can: "consultas_precificador" },
        { icone: 'mdi-cube', destino: '/consultas/precificadorlite', titulo: 'Precificador Lite', can: "consultas_precificadorlite" },
        { icone: 'mdi-cube', destino: '/consultas/produtos', titulo: 'Produtos', can: "consultas_produtos" },
        { icone: 'mdi-cube', destino: '/consultas/rastreabilidade', titulo: 'Rastreabilidade', can: "consultas_rastreabilidade" },
        { icone: 'mdi-cube', destino: '/consultas/semestre', titulo: 'Semestre', can: "consultas_semestre" },
        { icone: 'mdi-cube', destino: '/consultas/ultimoscadastros', titulo: 'Ultimos Cadastros', can: "consultas_ultimoscadastros" },
        { icone: 'mdi-cube', destino: '/consultas/validadecurta', titulo: 'Validade Curta', can: "consultas_validadecurta" }
    ]
}

export { routesConsultas, menuConsultas }