<template>
   <status-card
        icone="mdi-shopping-outline"
        cor="blue"
        :loading="loading">
        <template v-slot:header>
            <p class="text-h6">Total Faturado</p>
        </template>
        <template v-slot:subheader>
            Bruto <money readonly class="text-caption font-weight-medium" :value="Number(total)"></money>
            <br>
            Liq.: <money readonly class="text-caption font-weight-medium" :value="Number(totalLiquido)"></money>
        </template>
        <template v-slot:acoes>
            <v-btn icon  @click="getVendas">
                <v-icon color="blue" size="20">mdi-refresh</v-icon>
            </v-btn>
            <v-btn icon @click="openFaturamentoMes" elevation="0">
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
                        <v-toolbar-title>Notas Fiscais do Mês</v-toolbar-title>                          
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
                                <money readonly class="text-right" :value="item.valor"></money>
                            </template>
                            <template v-slot:[`item.data`]="{ item }">
                                <span>{{ moment(item.emissao).format('DD/MM/YYYY') }}</span>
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
    name: 'CardTotalFaturado',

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
            total: 0,
            devolucoesMes: 0,
            popup: false,
            tabela: {
                headers: [
                    {text: 'Nota', align: 'start', sortable: true, value: 'nf'},
                    {text: 'Emissão', align: 'start', sortable: true, value: 'emissao'},
                    {text: 'Cod. Cliente', align: 'start', sortable: true, value: 'codcliente'},
                    {text: 'Loja Cliente', align: 'start', sortable: true, value: 'loja'},
                    {text: 'Nome', align: 'start', sortable: true, value: 'cliente'},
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
                if (!resp.data.erro) {
                    this.total = resp.data.dados.faturamentomes
                    this.devolucoesMes = resp.data.dados.devolucao
                }
            }).finally(() => {
                this.loading = false
            });
        },

        openFaturamentoMes() {
            this.popup = true
            this.tabela.loading = true
            Service.getNotasPorPeriodo(true, this.vendedor, this.nucleo).then(resp => {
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

    computed: {
        totalLiquido() {
            if (this.total == 0) {
                return 0
            }
            return this.total - this.devolucoesMes
        }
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