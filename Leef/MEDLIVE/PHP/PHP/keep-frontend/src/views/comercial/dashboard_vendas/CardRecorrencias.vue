<template>
    <v-card :height="height">
        <v-card-title>
            <v-toolbar v-once elevation="0" dense :height="30">
                <v-toolbar-title>Recorrências</v-toolbar-title>                         
                <v-spacer></v-spacer>                            
            </v-toolbar>
        </v-card-title>
        <v-data-table 
                dense
                :headers="tabela.headers"
                :items="tabela.dados"
                :search="tabela.search"                            
                :options.sync="options"
                :server-items-length="tabela.total"
                :loading="tabela.loading"
                height="180">
                <template v-slot:[`item.idcliente`]="{ item }">
                    <v-btn icon @click="call(item.telefone)" small>
                        <v-icon color="green" size="15">mdi-phone</v-icon>
                    </v-btn>
                    <v-btn icon @click="openRecorrencia(item.idcliente, item.idproduto)" small>
                        <v-icon color="blue" size="15">mdi-open-in-new</v-icon>
                    </v-btn>
                </template>
                <template v-slot:[`item.prox_contato`]="{ item }">
                    <span>{{ new Date(item.prox_contato).toLocaleDateString() }}</span>
                </template>
            </v-data-table>
            <v-dialog
                v-model="popup"
                max-width="1300">
                <v-card>
                    <v-toolbar dark color="primary">
                        <v-btn icon dark @click="popup = false">
                            <v-icon>mdi-close</v-icon>
                        </v-btn>
                        <json-excel
                            :data="tabelaDetalhe.dados">
                            <v-btn icon dark>
                                <v-icon>mdi-download</v-icon>
                            </v-btn>
                        </json-excel>
                        <v-toolbar-title>Detalhes</v-toolbar-title>                          
                        <v-spacer></v-spacer>
                        <v-text-field                
                            v-model="tabelaDetalhe.search"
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
                            :headers="tabelaDetalhe.headers"
                            :items="tabelaDetalhe.dados"
                            :search="tabelaDetalhe.search" 
                            :loading="tabelaDetalhe.loading">
                            <template v-slot:[`item.ticket_medio`]="{ item }">
                                <money class="text-right" readonly :value="item.ticket_medio"></money>
                            </template>
                        </v-data-table>
                    </v-card-text>
                </v-card>
            </v-dialog>
    </v-card>
</template>

<script>
import Service from '@/services/CRMService'

export default {
    name: 'CardRecorrencias',

    props: {
        height: { default: 'auto' },
        vendedor: { default: null },
        nucleo: { default: null }
    },

    data: () => {
        return {
            tabela: {
                headers: [
                    {text: 'Cliente', align: 'start', sortable: true, value: 'cliente', width:'30%'},
                    {text: 'Produto', align: 'start', sortable: true, value: 'produto', width:'30%'},
                    {text: 'Perfil', align: 'start', sortable: true, value: 'perfil', width:'10%'},
                    {text: 'Próx. Contato', align: 'start', sortable: true, value: 'prox_contato', width:'15%'},
                    {text: 'Ações', align: 'center', sortable: false, value: 'idcliente', width:'15%'},
                ],
                options: {},
                total: 0,
                dados: [],
                search: '',
                loading: false
            },
            tabelaDetalhe: {
                headers: [
                    {text: 'Cliente', align: 'start', sortable: true, value: 'cliente'},
                    {text: 'Produto', align: 'start', sortable: true, value: 'produto'},
                    {text: 'Data', align: 'start', sortable: true, value: 'data'},
                    {text: 'Perfil', align: 'start', sortable: true, value: 'perfil'},
                    {text: 'Ticket médio', align: 'start', sortable: true, value: 'ticket_medio'}
                ],
                dados: [],
                search: '',
                loading: false
            },
            popup: false,
            options: {}
        }
    },

    methods: {
        getRecorrencia() {
            this.tabela.loading = true
            Service.getRecorrencia(undefined, undefined, undefined, this.options.page, this.options.itemsPerPage, undefined, undefined, undefined, undefined, undefined, undefined,  this.vendedor, undefined, undefined, this.nucleo).then(resp => {
                if (!resp.data.erro && resp.data.dados.data.length > 0) {
                   this.tabela.dados = resp.data.dados.data
                   this.tabela.total = resp.data.dados.total
                }
                this.tabela.loading = false
            })
        },

        openRecorrencia(idcliente, idproduto) {
            this.popup = true
            this.tabelaDetalhe.loading = true
            Service.getRecorrencia(true, idcliente, idproduto, this.options.page, this.options.itemsPerPage, undefined, undefined, undefined, undefined, undefined, undefined,  this.vendedor, undefined, undefined, this.nucleo).then(resp => {
                if (!resp.data.erro && resp.data.dados.length > 0) {
                    this.tabelaDetalhe.dados = resp.data.dados
                }
                this.tabelaDetalhe.loading = false
            })
        },
    },

    watch: {
        options: {
            handler () {     
                this.tabela.loading = true
                const { sortBy, sortDesc, page, itemsPerPage } = this.options
                Service.getRecorrencia(undefined,undefined,undefined, this.options.page, this.options.itemsPerPage, this.options.sortBy[0], this.options.sortDesc[0]).then(resp => {                                    
                    this.tabela.total = resp.data.dados.total
                    this.tabela.dados = resp.data.dados.data                      
                    this.tabela.loading = false
                })                
            },
            deep: true,
        },
        vendedor: function(val, oldVal) {
            if (val != oldVal) {
                this.getRecorrencia()
            }
        },
        nucleo: function(val, oldVal) {
            if (val != oldVal) {
                this.getRecorrencia()
            }
        }
    }, 
}
</script>