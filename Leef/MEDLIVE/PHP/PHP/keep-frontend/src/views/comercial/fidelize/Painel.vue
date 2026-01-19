<template>
    <v-container fluid>
        <v-data-table 
            dense
            :items="ordens"
            :headers="headers"
        >
            <template v-slot:[`top`]>
                <v-toolbar flat>
                    <v-spacer />
                    <v-btn small color="green" dark right @click="carregar" class="mr-2"><v-icon>mdi-refresh</v-icon> Atualizar</v-btn>
                    <v-btn small color="blue" dark right @click="importar">Importar Novas</v-btn>
                </v-toolbar>
            </template>

            <template v-slot:[`item.acoes`]="{item}">
                <v-btn small icon :disabled="item.status != 'Pendente Cotação'" @click="openConvercao(item)"><v-icon color="green">mdi-flash</v-icon></v-btn>
                <v-btn small icon :disabled="item.status != 'Resposta encaminhada'" @click="openCancelDlg(item)"><v-icon color="red">mdi-cancel</v-icon></v-btn>
            </template>
        </v-data-table>
        <v-overlay :value="overlay">
            <v-progress-linear indeterminate size="64" color="red"></v-progress-linear>
            <p class="text--center">{{ overlayMessage }}</p>
        </v-overlay>
        <dlg-convercao :idpedido="idpedidoSel" v-model="showConv" @result="resultDlg"/>
        <confirm-dialog v-model="cancelDlg" @result="cancelResponse">
            <h2 class="text--display">Cancelar a resposta do pedido {{pedidoSel.order_code}} ? </h2>
        </confirm-dialog>
    </v-container>
</template>

<script>
import Service from '@/services/FidelizeService'
import DlgConvercao from './DlgConvercao.vue'
import ConfirmDialog from '@/components/Shared/ConfirmDialog'

export default {
    components: { DlgConvercao, ConfirmDialog },

    name: 'PainelFidelize',

    data: () => {
        return {
            ordens: [],
            headers: [
                { text: "Pedido Fidelize", align: "left", sortable: true, value: "order_code", width: '150px'},
                { text: "Cliente", align: "left", sortable: true, value: "cliente.A1_NOME" },
                { text: "Cotação", align: "left", sortable: true, value: "cotacao.UA_NUM" },
                { text: "Pedido", align: "left", sortable: true, value: "pedido.C5_NUM" },
                { text: "Status", align: "left", sortable: true, value: "status", width: '150px' },
                { text: "Ações", align: "center", sortable: false, value: "acoes", width: '90px' },
            ],
            overlay: false,
            overlayMessage: '',
            idpedidoSel: 0,
            showConv: false,
            cancelDlg: false,
            pedidoSel: {}
        }
    },

    methods: {
        carregar() {
            this.overlay = true
            this.overlayMessage = 'Buscando dados...'
            Service.getOrders().then(resp => [
                this.ordens = resp.data.dados
            ]).finally(() => {
                this.overlay = false
            })
        },

        importar() {
            this.overlay = true
            this.overlayMessage = 'Contatando Fidelize...'
            Service.downloadOrders().then(resp => [
                this.carregar()
            ]).catch(err => {
                this.overlay = false
            })
        },

        openConvercao(item) {
            this.idpedidoSel = item.id
            this.showConv = true
        },

        resultDlg(event) {
            if (event) {
                this.carregar()
            }
        },

        cancelResponse(event) {
            if (!event) return;
            if (this.pedidoSel == {}) return
            Service.cancelar(this.pedidoSel.id).then(res => {
                this.carregar()
            }).catch(err => {
                console.error(err)
            })
        },

        openCancelDlg(item) {
            this.pedidoSel = item 
            this.cancelDlg = true
        }
    },

    mounted() {
        this.carregar()
    }
}
</script>