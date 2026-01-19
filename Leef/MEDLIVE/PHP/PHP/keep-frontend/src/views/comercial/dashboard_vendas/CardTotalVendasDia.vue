<template>
    <status-card
        icone="mdi-shopping"
        cor="red"
        :loading="loading">
        <template v-slot:header>
            <p class="text-h6">Total Vendas Dia</p>
        </template>
        <template v-slot:subheader>
            <money readonly class="subtitle-1 font-weight-medium" :value="Number(vendasDia)"></money>
        </template>
        <template v-slot:acoes>
            <v-btn icon @click="getVendas">
                <v-icon color="blue" size="20">mdi-refresh</v-icon>
            </v-btn>
            <v-btn icon @click="openVendasDia" elevation="0">
                <v-icon color="green" size="20">mdi-book-information-variant</v-icon>
            </v-btn>
            <v-dialog
                    v-model="popup"
                    max-width="1300">
                    <v-card>
                        <v-toolbar dark color="primary" dense>
                            <v-btn icon dark @click="popup = false">
                                <v-icon>mdi-close</v-icon>
                            </v-btn>
                            <json-excel
                                :data="tabela.dados">
                                <v-btn icon dark>
                                    <v-icon>mdi-download</v-icon>
                                </v-btn>
                            </json-excel>
                            <v-toolbar-title>Vendas Dia</v-toolbar-title>                          
                            <v-spacer></v-spacer>
                            <v-text-field                
                                v-model="tabela.search"
                                prepend-icon="mdi-magnify"
                                label="Buscar"                
                                single-line                    
                                hide-details 
                                dense
                                class="float-right search" 
                            />
                        </v-toolbar>
                        <v-card-text>
                            <v-data-table
                                dense
                                :headers="tabela.headers"
                                :items="tabela.dados"
                                :search="tabela.search" 
                                :loading="tabela.loading">
                                <template v-slot:[`item.valor`]="{ item }">
                                    <money class="text-right" readonly :value="Number(item.valor)"></money>
                                </template>
                            </v-data-table>
                        </v-card-text>
                    </v-card>
            </v-dialog>
        </template>
    </status-card>
</template>

<script>
import Service from '@/services/CRMService'
import StatusCard from '@/components/StatusCard'
import JsonExcel from 'vue-json-excel'

export default {
    name: 'CardTotalVendasDia',

    components: {
        StatusCard, JsonExcel
    },

    props: {
        vendedor: { default: null },
        nucleo: { default: null },
    },

    data: () => {
        return {
            loading: false,
            vendasDia: 0,
            popup: false,
            tabela: {
                headers: [
                    {text: 'Pedido', align: 'start', sortable: true, value: 'pedido'},
                    {text: 'Cod. Cliente', align: 'start', sortable: true, value: 'codcliente'},
                    {text: 'Loja Cliente', align: 'start', sortable: true, value: 'loja'},
                    {text: 'Nome', align: 'start', sortable: true, value: 'nome'},
                    {text: 'Valor', align: 'end', sortable: true, value: 'valor'}
                ],
                dados: [],
                search: '',
                loading: false
            }
        }
    },

    methods: {
        getVendas() {
            this.loading = true
            Service.getDadosVendas(null, this.vendedor, this.nucleo).then(resp => {
                this.vendasDia = resp.data.dados.vendasdia
            }).finally(() => {
                this.loading = false
            })
        },

        openVendasDia() {
            this.popup = true
            this.tabela.loading = true
            Service.getDadosVendas(true, this.vendedor, this.nucleo).then(resp => {
                if (!resp.data.erro) {
                    this.tabela.dados = resp.data.dados
                }
                this.tabela.loading = false
            })
        },
    },

    beforeMount() {
        this.getVendas()
    },

    watch: {
        vendedor: function(val, oldVal) {
            if (val != oldVal) {
                this.getVendas()
            }
        },
        nucleo: function(val, oldVal) {
            if (val != oldVal) {
                this.getVendas()
            }
        }
    }
}
</script>