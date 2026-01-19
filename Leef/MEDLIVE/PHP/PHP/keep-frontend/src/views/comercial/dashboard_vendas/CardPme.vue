<template>
   <status-card
        icone="mdi-medal-outline"
        cor="green"
        :loading="loading">
        <template v-slot:header>
            <p class="text-h6">PME</p>
        </template>
        <template v-slot:subheader>
            <span class="subtitle-1 font-weight-medium black--text">{{ pme }} </span>
        </template>
        <template v-slot:acoes>
            <v-btn icon @click="getPME">
                <v-icon color="blue" size="20">mdi-refresh</v-icon>
            </v-btn>
            <v-btn icon @click="openPME" elevation="0">
                <v-icon color="green" size="20">mdi-book-information-variant</v-icon>
            </v-btn>
            <v-dialog
                    v-model="popup"
                    max-width="1300">
                    <v-card>
                        <v-toolbar dark color="primary">
                            <v-btn icon dark @click="popup = false">
                                <v-icon>mdi-close</v-icon>
                            </v-btn>
                            <json-excel
                                :data="tabela.dados">
                                <v-btn icon dark>
                                    <v-icon>mdi-download</v-icon>
                                </v-btn>
                            </json-excel>
                            <v-toolbar-title>PMRE / PMC</v-toolbar-title>                          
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
                                :headers="tabela.headers"
                                :items="tabela.dados"
                                :search="tabela.search" 
                                :loading="tabela.loading">
                                <template v-slot:[`item.valor`]="{ item }">
                                    <money class="text-right" readonly :value="item.valor"></money>
                                </template>
                                <template v-slot:[`item.emissao`]="{ item }">
                                    <span>{{ new Date(item.emissao).toLocaleDateString() }}</span>
                                </template>
                                <template v-slot:[`item.vecto`]="{ item }">
                                    <span>{{ new Date(item.vecto).toLocaleDateString() }}</span>
                                </template>
                                <template v-slot:[`item.baixa`]="{ item }">
                                    <span>{{ new Date(item.baixa).toLocaleDateString() }}</span>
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
    name: 'CardPme',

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
            pme: 0,
            popup: false, 
            tabela: {
                headers: [
                    {text: 'Código', align: 'start', sortable: true, value: 'codigo'},
                    {text: 'Loja', align: 'start', sortable: true, value: 'loja'},
                    {text: 'Nome', align: 'start', sortable: true, value: 'nome'},
                    {text: 'Emissão', align: 'start', sortable: true, value: 'emissao'},
                    {text: 'Vencimento', align: 'start', sortable: true, value: 'vecto'},
                    {text: 'Baixa', align: 'start', sortable: true, value: 'baixa'},
                    {text: 'PMRE', align: 'start', sortable: true, value: 'pmre'},
                    {text: 'PMC', align: 'start', sortable: true, value: 'pmc'}
                ],
                dados: [],
                search: '',
                loading: false
            }
        }
    },

    methods: {
        getPME() {
            this.loading = true
            Service.getPME(null, this.vendedor, this.nucleo).then((resp => {
                if (!resp.data.erro) {
                    this.pme = 'PMRE ' + Math.trunc(resp.data.dados.pmre).toString() + 'd' + ' / ' + Math.trunc(resp.data.dados.pmc).toString() + 'd' + ' PMC'
                }
            })).finally(() => {
                this.loading = false
            })
        },

        openPME() {
            this.popup = true
            this.tabela.loading = true
            Service.getPME(true, this.vendedor, this.nucleo).then(resp => {
                if (!resp.data.erro && resp.data.dados.length > 0) {
                    this.tabela.dados = resp.data.dados
                }
                this.tabela.loading = false
            })
        },
    },

    beforeMount() {
        this.getPME()
    },

    watch: {
        vendedor: function(val, oldVal) {
            if (val != oldVal) {
                this.getPME()
            }
        },
        nucleo: function(val, oldVal) {
            if (val != oldVal) {
                this.getPME()
            }
        }
    }
}
</script>