<template>
    <v-card :height="height" :loading="loading">
        <v-card-title class="pt-2">
            <h5>Situação de Pedido</h5>
            <v-spacer />
            <v-text-field v-model="search" label="Busca" dense />
            <json-excel
                :data="pedidosBloqueados">
                <v-spacer></v-spacer>
                <v-btn icon small>
                    <v-icon>mdi-download</v-icon>
                </v-btn>
            </json-excel>
        </v-card-title>
        <v-card-text>
            <v-divider />
            <v-data-table 
                dense 
                :search="search"
                :items="pedidosBloqueados" 
                :headers="headers"
                hide-default-footer
                :items-per-page="50"
                :height="height - 70">
                <v-data-footer disable-pagination disable-items-per-page/>
                <template v-slot:[`item.valor`]="{ item }">
                    <span>{{ Number(item.valor).toLocaleString() }}</span>
                </template>
            </v-data-table>
        </v-card-text>
    </v-card>
</template>

<script>
import JsonExcel from 'vue-json-excel'
import CRM from '@/services/CRMService'
import Faturamento from '@/services/FaturamentoService'

export default {
    name: 'CardSituacaoPedidos',

    props: {
        height: { default: 'auto' },
        vendedor: { default: null },
        nucleo: { default: null }
    },

    components: {
        JsonExcel
    },
    
    data: () => {
        return {
            pedidosBloqueados: [{}],
            loading: false,
            search: '',
            headers: [
                { text:"Pedido", align:"start", sortable: true, value:"pedido", width: "90px" },
                { text:"Cliente", align:"start", sortable: true, value:"cliente" },
                { text:"Situação", align:"start", sortable: true, value:"motivo" },
                { text:"NF", align:"start", sortable: true, value:"nf" },
                { text:"Valor", align:"end", sortable: true, value:"valor" }
            ]
        }
    },

    mounted() {
        this.getPedidosBloqueados()
    },

    methods: {
        getPedidosBloqueados() {
            this.loading = true
            CRM.getPedidosBloqueados(this.vendedor, this.nucleo).then(resp => {
                this.pedidosBloqueados = resp
            }).finally(() => {
                this.loading = false
            })

            Faturamento.getNotasSemCarga(this.vendedor, this.nucleo).then(resp => {
                resp.data.dados.forEach(nota => {
                    this.pedidosBloqueados.push({
                        pedido: nota.itens.length > 0 ? nota.itens[0].D2_PEDIDO : '',
                        cliente: nota.cliente.A1_NOME,
                        motivo: 'Sem Carga',
                        nf: nota.F2_DOC,
                        valor: nota.itens.reduce((prev, i) => { 
                            return { D2_VALBRUT: Number(prev.D2_VALBRUT) + Number(i.D2_VALBRUT) }
                        }).D2_VALBRUT,
                    })
                })
            })
        }
    },

    watch: {
        vendedor: function(val, oldVal) {
            if (val != oldVal) {
                this.getPedidosBloqueados()
            }
        },
        nucleo: function(val, oldVal) {
            if (val != oldVal) {
                this.getPedidosBloqueados()
            }
        }
    }
}
</script>