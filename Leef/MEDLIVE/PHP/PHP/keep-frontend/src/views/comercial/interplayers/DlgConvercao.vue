<template>
    <v-dialog v-model="show" max-width="900px" persistent>
        <v-card>
            <v-toolbar color="primary" dark dense>
                <v-toolbar-title>Cancelamento de Pedido</v-toolbar-title>
                <v-spacer />
                <v-btn icon dark @click="$emit('result', false); show = false"><v-icon>mdi-close</v-icon></v-btn>
            </v-toolbar>
            <v-card-text class="align-center justify-center py-2">
                <v-row>
                    <v-col>
                        <v-text-field readonly v-model="pedido.pedido_portal" label="Pedido Portal" dense />
                    </v-col>
                    <v-col cols="10">
                        <v-text-field readonly label="Cliente" dense  v-model="cliente"/>
                    </v-col>
                </v-row>
                <v-divider />
                <v-data-table 
                    dense
                    :loading="loading"
                    :items="pedido.itens"
                    :headers="headers"
                    item-key="id"
                >
                    <template v-slot:[`item.net_value`]="{ item }">
                        {{ Number(item.net_value).toLocaleString() }}
                    </template>
                </v-data-table>
                <v-divider />
                <v-col cols="6">
                    <v-autocomplete :items="reasons" label="Motivos de Cancelamento" clearable v-model="reason" dense/>
                </v-col>
            </v-card-text>
            <v-card-actions class="pb-2 justify-center">
                <v-btn color="error" :dark="reason != null" @click="doCancelar" :disabled="reason == null" :loading="cancelando">Confirmar Cancelamento</v-btn>
            </v-card-actions>
        </v-card>
    </v-dialog>
</template>

<script>
import Service from '@/services/InterplayersService'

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
                { text: "Código", align: "left", sortable: false, value: "produto_sb1.B1_COD" },
                { text: "Descrição", align: "left", sortable: false, value: "produto_sb1.B1_DESC" },
                { text: "EAN", align: "left", sortable: false, value: "ean" },
                { text: "Quantidade", align: "right", sortable: false, value: "quantidade" }
            ],
            cancelando: false,
            reasons: [
                { text: 'Problemas Cadastrais', value: '1' },
                { text: 'Falta de Limite de Crédito', value: '2' }, 
                { text: 'Não alcançou valor mínimo', value: '3' },
                { text: 'Layout incorreto', value: '4' },
                { text: 'Produto não cadastrado / desativado / EAN incorreto', value: '5' },
                { text: 'Falta de estoque', value: '6' },
                { text: 'Estoque insuficiente', value: '7' },
                { text: 'Cliente sem alvará / vencido', value: '8' },
                { text: 'Cliente inválido', value: '9' },
                { text: 'Produto bloqueado', value: '10' },
                { text: 'Produto não cadastrado no projeto', value: '11' },
                { text: 'Pedido já enviado', value: '12' },
                { text: 'Cliente bloqueado', value: '13' },
                { text: 'Motivo não especificado', value: '97' },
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
            this.cancelando = true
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
                this.cancelando = false
            })
        },

        doCancelar() {
            if (!this.reason) return
            this.cancelando = true
            let itens = []
            this.pedido.itens.forEach(element => {
                itens.push({
                    ...element,
                    motivo_cancelamento: this.reason
                })
            });
            Service.cancelar(this.pedido.id, itens).then(res => {
                this.$emit('result', res);
                this.show = false
            }).catch(err => {
                console.error(err)
            }).finally(() => {
                this.cancelando = false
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
                    this.carregar()
                }
            }
        }
    }
}
</script>



