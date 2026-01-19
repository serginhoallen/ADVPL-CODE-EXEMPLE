<template>
    <v-card v-if="chamados.length > 0">
        <v-card-title class="py-2">
            <h2 class="title">Chamados pendentes de aprovação</h2>
        </v-card-title>
        <v-data-table 
            dense
            :items="chamados"
            :headers="headers"
        >
            <template v-slot:[`item.tarefa.data_fim`]="{ item }">
                {{ $moment(item.tarefa.data_fim).format('DD/MM/YYYY HH:mm') }}
            </template>
            <template v-slot:[`item.tarefa.data_ini`]="{ item }">
                {{ $moment(item.tarefa.data_ini).format('DD/MM/YYYY HH:mm') }}
            </template>
            <template v-slot:[`item.actions`]="{ item }">
                <v-btn x-small color="success" @click.stop="ver(item)">Ver</v-btn>
            </template>
        </v-data-table>
        <dlg-aprovacao-chamado :chamado="chamadoSel" v-model="dlgVer" @result="postDlg"/>
    </v-card>
</template>

<script>
import Service from '@/services/TarefaService'
import DlgAprovacaoChamado from '../Forms/DlgAprovacaoChamado.vue'

export default {
    name: 'ChamadosPendentesAprovacao',

    components: { DlgAprovacaoChamado },

    data: () => {
        return {
            headers: [
                { text: 'Chamado', value: 'id', width: '120px' },
                { text: 'Responsável', value: 'responsavel.nome' },
                { text: 'Assunto', value: 'assunto' },
                { text: 'Abertura', value: 'tarefa.data_ini', width: '140px' },
                { text: 'Fechamento', value: 'tarefa.data_fim', width: '140px' },
                { text: 'Ações', value: 'actions', width: '90px', align: 'center' }
            ],
            chamados: [],
            chamadoSel: {},
            dlgVer: false
        }
    },

    methods: {
        carregar() {
            Service.getTarefasTI(null, null, null, null, false, false, false, false, true).then(resp => {
                this.chamados = resp.data.dados
            })
        },

        ver(item) {
            this.chamadoSel = item 
            this.dlgVer = true
        },

        postDlg(event) {
            if (event) {
                this.carregar()
            }
        }
    },

    created() {
        this.carregar()
    }
}
</script>