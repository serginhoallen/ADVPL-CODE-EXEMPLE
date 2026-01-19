<template>
    <v-dialog v-model="show" max-width="900px" persistent>
        <v-card>
            <v-toolbar color="primary" dark dense>
                <v-toolbar-title>Conversão em Cotação</v-toolbar-title>
                <v-spacer />
                <v-btn icon dark @click="$emit('result', false); show = false"><v-icon>mdi-close</v-icon></v-btn>
            </v-toolbar>
            <v-card-text class="align-center justify-center py-2">
                <v-row>
                    <v-col>
                        <v-text-field readonly v-model="pedido.order_code" label="Pedido Fidelize" dense />
                    </v-col>
                    <v-col cols="10">
                        <v-text-field readonly label="Cliente" dense  v-model="cliente"/>
                    </v-col>
                </v-row>
                <v-divider />
                <v-data-table 
                    show-select
                    dense
                    :loading="loading"
                    :items="pedido.itens"
                    :headers="headers"
                    item-key="id"
                    v-model="itemsSelected"
                >
                    <template v-slot:[`item.net_value`]="{ item }">
                        {{ Number(item.net_value).toLocaleString() }}
                    </template>
                </v-data-table>
                <v-divider />
                <v-col cols="6">
                    <v-autocomplete :items="reasons" label="Motivos de Não Atendimento" clearable v-model="reason" dense/>
                </v-col>
            </v-card-text>
            <v-card-actions class="pb-2 justify-center">
                <v-btn color="success" :dark="itemsSelected.length > 0" @click="converter" :loading="convertendo" :disabled="itemsSelected.length == 0">Gerar Cotação</v-btn>
                <v-btn color="error" :dark="reason != null" @click="naoAtender" :disabled="reason == null" :loading="convertendo">Não atender</v-btn>
            </v-card-actions>
        </v-card>
    </v-dialog>
</template>

<script>
import Service from '@/services/FidelizeService'

export default {
    name: 'DlgConvercao',
    props: {
        value: Boolean,
        idpedido: { required: true}
    },
    data() {
        return {
            pedido: {},
            loading: false,
            headers: [
                { text: "Código", align: "left", sortable: false, value: "produto.B1_COD" },
                { text: "Descrição", align: "left", sortable: false, value: "produto.B1_DESC" },
                { text: "Quantidade", align: "right", sortable: false, value: "amount" },
                { text: "Estoque", align: "right", sortable: false, value: "saldo" },
                { text: "Desconto", align: "right", sortable: false, value: "discount_percentage" },
                { text: "Vlr. Liquido", align: "right", sortable: false, value: "net_value" }
            ],
            itemsSelected: [],
            convertendo: false,
            reasons: [
                { text: 'FALTA NO ESTOQUE', value: 'STOCK_SHORTAGE' },
                { text: 'PROBLEMAS DE CRÉDITO', value: 'CREDIT_SHORTAGE' },
                { text: 'CLIENTE NÃO CADASTRADO', value: 'CLIENT_NOT_REGISTERED' },
                { text: 'PEDIDO DUPLICADO', value: 'DUPLICATE_ORDER' },
                { text: 'ALVARÁ VENCIDO', value: 'LICENSE_DATE_EXPIRED' },
                { text: 'PROBLEMAS CADASTRAIS', value: 'REGISTRATION_PROBLEMS' },
                { text: 'CLIENTE BLOQUEADO', value: 'CLIENT_BLOCKED' },  
            ],
            reason: null
        }
    },
    computed: {
        show: {
            get() {
                return this.value
            },
            set(value) {
                this.$emit('input', value)
            }
        },

        cliente: function() {
            return this.pedido.cliente.A1_COD + '/' + this.pedido.cliente.A1_LOJA + ' - ' + this.pedido.cliente.A1_NOME
        }
    },

    methods: {
        carregar() {
            this.loading = true
            Service.showOrder(this.idpedido).then(res => {
                this.pedido = res.data.dados
            }).finally(() => {  
                this.loading = false 
            })
        },

        converter() {
            if (this.itemsSelected.length == 0) return
            this.convertendo = true
            const dados = {
                id: this.pedido.id,
                itens: this.itemsSelected
            }
            return Service.gerarcotacao(dados).then(res => {
                this.$emit('result', res);
                this.show = false
            }).catch(err => {
                console.error(err)
            }).finally(() => {
                this.convertendo = false
            })
        },

        naoAtender() {
            if (!this.reason) return
            this.convertendo = true
            Service.naoAtender(this.pedido.id, this.reason).then(res => {
                this.$emit('result', res);
                this.show = false
            }).catch(err => {
                console.error(err)
            }).finally(() => {
                this.convertendo = false
            })
        }
    },

    watch: {
        idpedido: {
            deep: true,
            immediate: true,
            handler: function (val, oldVal) {
                if (val != oldVal && val > 0){
                    this.pedido = {}
                    this.reason = null
                    this.itemsSelected = []
                    this.carregar()
                }
            }
        }
    }
}
</script>



