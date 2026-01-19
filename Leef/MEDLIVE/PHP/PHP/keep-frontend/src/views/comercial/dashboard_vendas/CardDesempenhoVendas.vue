<template>
    <v-card :height="height" :loading="loading">
        <v-card-title>
            <v-toolbar
                elevation="0"
                dense>
                <v-toolbar-title>Desempenho de Vendas</v-toolbar-title>
                <v-spacer></v-spacer>
                <v-btn icon @click="openDesempenho" elevation="0" x-small>
                    <v-icon color="green" >mdi-book-information-variant</v-icon>
                </v-btn>
                <v-dialog
                    v-model="popup"
                    max-width="1200">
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
                            <v-toolbar-title>Desempenho do Dia</v-toolbar-title>                          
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
                            </v-data-table>
                        </v-card-text>
                    </v-card>
                </v-dialog>
            </v-toolbar>
        </v-card-title>
        <dx-chart
            id="chart"
            :data-source="grafico.valores">
            <dx-size :height="280" />
            <dx-common-series-settings
                type="line"
                :argument-field="grafico.campobase">
                <dx-label :format="customLabel" />
            </dx-common-series-settings>
            <dx-series
                v-for="metrica in grafico.metricas"
                :key="metrica.value"
                :value-field="metrica.value"
                :name="metrica.name" />
            <dx-legend
                vertical-alignment="top"
                horizontal-alignment="center"
                item-text-position="right" />
            <dx-tooltip :enabled="true" />
        </dx-chart>
    </v-card>
</template>

<script>
import DxChart, { DxSize, DxSeries, DxLegend, DxLabel, DxCommonSeriesSettings, DxTooltip } from 'devextreme-vue/chart';
import JsonExcel from 'vue-json-excel'
import CRM from '@/services/CRMService'

export default {
    name: 'CardDesempenhoVendas',

    components: {
        DxChart, DxSize, DxLabel, DxSeries, DxLegend, DxCommonSeriesSettings, DxTooltip, JsonExcel
    },

    props: {
        height: { default: 'auto' },
        vendedor: { default: null },
        nucleo: { default: null }
    },

    data: () => {
        return {
            loading: false,
            grafico: {
                valores: [],
                campobase: 'data',
                metricas: [
                    { value: 'meta', name: 'Meta R$' },
                    { value: 'vendas', name: 'Vendas R$' }
                ]
            },
            tabela: {
                headers: [
                    {text: 'Pedido', align: 'start', sortable: true, value: 'pedido'},
                    {text: 'Cod. Cliente', align: 'start', sortable: true, value: 'cliente'},
                    {text: 'Loja Cliente', align: 'start', sortable: true, value: 'loja'},
                    {text: 'Nome', align: 'start', sortable: true, value: 'nome'},
                    {text: 'Total', align: 'end', sortable: true, value: 'valor'},
                ],
                dados: [],
                search: '',
                loading: false
            },
            filtro: {
                popup: false,
                mes: ''
            },
            popup: false
        }
    },

    methods: {
        getDesempenho() {
            this.loading = true
            if (this.filtro.popup == true) {
                this.filtro.popup = false
            }
            CRM.getGraficoDesempenho(false, this.filtro.mes, this.vendedor, this.nucleo).then(resp => {
                let valores = []
                if (!resp.data.erro && resp.data.dados.length > 0) {
                    valores = resp.data.dados
                }
                this.grafico.valores = valores
            }).finally(() => {
                this.loading = false
            })
        },

        openDesempenho() {
            this.popup = true
            this.tabela.loading = true
            CRM.getGraficoDesempenho(true).then(resp => {
                if (!resp.data.erro && resp.data.dados.length > 0) {
                    this.tabela.dados = resp.data.dados
                }
                this.tabela.loading = false
            })
        },

        customLabel(value) {
            return value.toLocaleString('pt-BR');
        },
    },

    beforeMount() {
        this.getDesempenho()
    },

    watch: {
        vendedor: function(val, oldVal) {
            if (val != oldVal) {
                this.getDesempenho()
            }
        },
        nucleo: function(val, oldVal) {
            if (val != oldVal) {
                this.getDesempenho()
            }
        }
    }
}
</script>