<template>
    <v-container fluid>
        <v-data-table 
            dense
            :items="ordens"
            :headers="headers"
            disable-pagination
            hide-default-footer
        >
            <template v-slot:[`top`]>
                <v-toolbar flat>
                    <v-btn small color="gray" dark  @click="dlgLegendas = true">Legendas</v-btn>
                    <v-select 
                        class="pt-5 pl-3"
                        style="max-width: 200px"
                        dense 
                        v-model="filtroTipo" 
                        label="Tipo" 
                        :items="[{text: 'Todos', value: null},{text: 'Venda', value: 'V'},{text: 'Compra', value: 'C'}]"
                        @change="applyFilter"
                    />
                    <v-checkbox class="pt-5 pl-3" small v-model="filtroEncerrados" label="Exibir Encerradas" @change="applyFilter"/>
                    <v-spacer />
                    <v-btn small color="green" dark right @click="carregar" class="mr-2"><v-icon>mdi-refresh</v-icon> Atualizar</v-btn>
                    <v-btn small color="blue" dark right @click="importar">Importar Novas</v-btn>
                </v-toolbar>
            </template>

            <template v-slot:[`item.tipo`]="{item}">
                {{ item.tipo == 'C' ? 'Compra' : 'Venda'}}
            </template>

            <template v-slot:[`item.acoes`]="{item}">
                <v-btn :disabled="item.envio_nf || !item.pedido_portal || item.envio_cancel || item.tipo == 'C'" small icon @click="openConvercao(item)"><v-icon color="red">mdi-cancel</v-icon></v-btn>

                <!-- <v-btn small icon :disabled="item.status != 'Resposta encaminhada'" @click="openCancelDlg(item)"><v-icon color="red">mdi-cancel</v-icon></v-btn> -->
            </template>

            <template v-slot:[`item.id`]="{item}">
                <v-icon :color="getStatus(item)" small>mdi-circle</v-icon>
            </template>
        </v-data-table>
        <v-overlay :value="overlay">
            <v-progress-linear indeterminate size="64" color="red"></v-progress-linear>
            <p class="text--center">{{ overlayMessage }}</p>
        </v-overlay>
        <dlg-legendas v-model="dlgLegendas" :dados="legendas" />
        <dlg-convercao :idpedido="idpedidoSel" v-model="showConv" @result="carregar" />
    </v-container>
</template>

<script>
import Service from '@/services/InterplayersService'
import DlgLegendas from '@/components/DlgLegendas'
import DlgConvercao from '@/views/comercial/interplayers/DlgConvercao'

export default {
    components: { DlgLegendas, DlgConvercao },

    name: 'PainelInterplayers',

    data: () => {
        return {
            ordens: [],
            original: [],
            headers: [
                { text: "Status", align: "center", sortable: true, value: "id", width: '100px' },
                { text: "Tipo", align: "center", sortable: true, value: "tipo", width: '100px' },
                { text: "Pedido Interplayers", align: "left", sortable: true, value: "pedido_portal", width: '160px'},
                { text: "Cliente", align: "left", sortable: true, value: "cliente.A1_NOME" },
                { text: "Cotação", align: "left", sortable: true, value: "cotacao_erp" },
                { text: "Pedido", align: "left", sortable: true, value: "pedido_erp" },
                { text: "Nota Fiscal", align: "left", sortable: true, value: "nf" },
                { text: "Situação", align: "left", sortable: true, value: "status" },
                { text: "Ações", align: "center", sortable: false, value: "acoes", width: '90px' },
            ],
            overlay: false,
            overlayMessage: '',
            dlgLegendas: false,
            legendas: [
                { color: 'orange', text: 'Sem cotação no CallCenter' },
                { color: 'red', text: 'Sem pedido Portal (Erro ao gerar pedido na Interplayers)' },
                { color: 'blue', text: 'Aguardando pedido no Protheus' },
                { color: 'brown', text: 'Aguardando Nota Fiscal' },
                { color: 'purple', text: 'Aguardando envio de retorno' },
                { color: 'gray', text: 'Aguardando envio de NF' },
                { color: 'green', text: 'Encerrado' },
                { color: 'black', text: 'Cancelado' },
                { color: 'green', text: 'Gerar Cotação', icon: 'mdi-flash' }

            ],
            showConv: false,
            idpedidoSel: null,
            filtroEncerrados: false,
            filtroTipo: null
        }
    },

    methods: {
        carregar() {
            this.overlay = true
            this.overlayMessage = 'Buscando dados...'
            Service.getOrders().then(resp => {
                this.original = resp.data.dados
                this.applyFilter()
            }).finally(() => {
                this.overlay = false
            })
        },

        applyFilter() {
            this.ordens = this.original
            if (!this.filtroEncerrados || this.filtroTipo) {
                this.ordens = this.ordens.filter(item => !((item.nf && item.envio_nf) || item.envio_cancel))
            }
            if (this.filtroTipo) {
                this.ordens = this.ordens.filter(i => i.tipo == this.filtroTipo)
            }
        },

        getStatus(item) {
            if (!item.cotacao_erp) {
                return 'orange' //Sem cotação no Call Center
            } else if (!item.pedido_portal) {
                return 'red' //Sem pedido Portal (Erro ao gerar pedido na Interplayers)
            } else if (item.envio_cancel && item.pedido_portal) {
                return 'black' //Cancelado
            } else if (!item.pedido_erp) {
                return 'blue' //Aguardando pedido no Protheus
            } else if (!item.nf) {
                return 'brown' //Aguardando Nota Fiscal
            } else if (!item.envio_retorno && item.pedido_erp && item.nf) {
                return 'purple' //Aguarda envio de retorno
            } else if (!item.envio_nf && item.envio_retorno) {
                return 'gray' //Aguardando envio de NF
            } else if (item.nf && item.envio_nf) {
                return 'green' //Finalizado
            }
        },

        importar() {
            this.overlay = true
            this.overlayMessage = 'Contatando Interplayers...'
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