import AberturaSac from '@/views/sac/AberturaSac'
import EdicaoSac from '@/views/sac/EdicaoSac'
import ConsultaSac from '@/views/sac/ConsultaSac'
import ListaSac from '@/views/sac/ListaSac'
import PendenciasSac from '@/views/sac/PendenciasSac'
import FaturamentoDivergente from '@/views/sac/FaturamentoDivergente'
import CadOrigens from '@/views/sac/CadOrigens'
import CadMotivos from '@/views/sac/CadMotivos'
import CadAprovacoes from '@/views/sac/CadAprovacoes'
import CadOcorridos from '@/views/sac/CadOcorridos'
import CadSolucoes from '@/views/sac/CadSolucoes'
import CadEncaminhamentos from '@/views/sac/CadEncaminhamentos'
import CadOrigemProblema from '@/views/sac/CadOrigemProblema'
import Tarefas from '@/views/sac/Tarefas'
import CadTipos from '@/views/sac/CadTipos'
import CadPrioridades from '@/views/sac/CadPrioridades'
import CadMotivosOcorridoSolucao from '@/views/sac/CadMotivosOcorridoSolucao' 

const routesSAC = [
    {
        path: '/sac/consulta',
        name: 'SAC',
        component: ConsultaSac,
        props: {can: 'sac_consulta'}
    },
    {
        path: '/sac/abertura',
        name: 'Abrir SAC',
        component: AberturaSac,
        props: {can: 'sac_abertura'}
    },
    {
        path: '/sac/editar/:id',
        name: 'Editar SAC',
        component: EdicaoSac,
        props: {can: 'sac_edicao'}
    },
    {
        path: '/sac/cadorigens',
        name: 'Origens',
        component: CadOrigens,
        props: {can: 'sac_cadorigens'}
    },
    {
        path: '/sac/cadmotivos',
        name: 'Motivos',
        component: CadMotivos,
        props: {can: 'sac_cadmotivos'}
    },
    {
        path: '/sac/cadocorrido',
        name: 'Ocorridos',
        component: CadOcorridos,
        props: {can: 'sac_cadocorrido'}
    },
    {
        path: '/sac/cadsolucoes',
        name: 'Soluções',
        component: CadSolucoes,
        props: {can: 'sac_cadsolucoes'}
    },
    {
        path: '/sac/cadaprovacoes',
        name: 'Tipos de Aprovação',
        component: CadAprovacoes,
        props: {can: 'sac_cadaprovacoes'}
    },
    {
        path: '/sac/cadencaminhamentos',
        name: 'Tipos de Encaminhamento',
        component: CadEncaminhamentos,
        props: {can: 'sac_cadencaminhamentos'}
    },
    {
        path: '/sac/cadorigemproblema',
        name: 'Origens de Problema',
        component: CadOrigemProblema,
        props: {can: 'sac_origemproblema'}
    },
    {
        path: '/sac/cadtipos',
        name: 'Tipos de SAC',
        component: CadTipos,
        props: {can: 'sac_tipos'}
    },
    {
        path: '/sac/cadprioridades',
        name: 'Prioridades de SAC',
        component: CadPrioridades,
        props: {can: 'sac_prioridades'}
    },
    {
        path: '/sac/pendencias',
        name: 'Pendências SAC',
        component: PendenciasSac,
        props: {can: 'sac_pendencias'}
    },
    {
        path: '/sac/tarefas',
        name: 'Tarefas',
        component: Tarefas,
        props: {can: 'sac_tarefas'}
    },
    {
        path: '/sac/lista',
        name: 'Consultar SAC',
        component: ListaSac,
        props: {can: 'sac_lista'}
    },
    {
        path: '/sac/faturamentodivergente',
        name: 'Faturamento Divergente',
        component: FaturamentoDivergente,
        props: {can: 'sac_faturamentodivergente'}
    },
    {
        path: '/sac/cadmotivoxsolucao',
        name: 'Relação Motivo x Solução',
        component: CadMotivosOcorridoSolucao,
        props: {can: 'sac_motivoxsolucao'}
    }
]

const menuSAC = {
    icone: 'mdi-phone-classic',
    titulo: 'SAC',
    can: 'sac',
    submenus: [
        {
            icone: 'mdi-phone-classic',
            titulo: 'Abrir SAC',
            destino: '/sac/consulta',
            can: 'sac_consulta'
        },
        {
            icone: 'mdi-table-search',
            titulo: 'Consultar SAC',
            destino: '/sac/lista',
            can: 'sac_lista'
        },
        {
            icone: 'mdi-table-search',
            titulo: 'Pendências SAC',
            destino: '/sac/pendencias',
            can: 'sac_pendencias'
        },
        {
            icone: 'mdi-cash-multiple',
            titulo: 'Faturamento Divergente',
            destino: '/sac/faturamentodivergente',
            can: 'sac_faturamentodivergente'
        },
        {
            icone: 'mdi-check-all',
            titulo: 'Tarefas',
            destino: '/sac/tarefas',
            can: 'sac_tarefas'
        },
        {
            icone: 'mdi-file-table-box-outline',
            titulo: 'Origens',
            destino: '/sac/cadorigens',
            can: 'sac_cadorigens'
        },
        {
            icone: 'mdi-file-table-box-outline',
            titulo: 'Motivos',
            destino: '/sac/cadmotivos',
            can: 'sac_cadmotivos'
        },
        {
            icone: 'mdi-file-table-box-outline',
            titulo: 'Ocorridos',
            destino: '/sac/cadocorrido',
            can: 'sac_cadocorrido'
        },
        {
            icone: 'mdi-file-table-box-outline',
            titulo: 'Soluções',
            destino: '/sac/cadsolucoes',
            can: 'sac_cadsolucoes'
        },
        {
            icone: 'mdi-file-table-box-outline',
            titulo: 'Tipos de Aprovação',
            destino: '/sac/cadaprovacoes',
            can: 'sac_cadaprovacoes'
        },
        {
            icone: 'mdi-file-table-box-outline',
            titulo: 'Tipos de Encaminhamento',
            destino: '/sac/cadencaminhamentos',
            can: 'sac_cadencaminhamentos'
        },
        {
            icone: 'mdi-file-table-box-outline',
            titulo: 'Setores de Origem Problema',
            destino: '/sac/cadorigemproblema',
            can: 'sac_origemproblema'
        },
        {
            icone: 'mdi-file-table-box-outline',
            titulo: 'Tipos de SAC',
            destino: '/sac/cadtipos',
            can: 'sac_tipos'
        },
        {
            icone: 'mdi-file-table-box-outline',
            titulo: 'Prioridades',
            destino: '/sac/cadprioridades',
            can: 'sac_prioridades'
        },
        {
            icone: 'mdi-file-table-box-outline',
            titulo: 'Relação Motivo x Solução',
            destino: '/sac/cadmotivoxsolucao',
            can: 'sac_motivoxsolucao'
        }
    ]
}


export { routesSAC, menuSAC }
