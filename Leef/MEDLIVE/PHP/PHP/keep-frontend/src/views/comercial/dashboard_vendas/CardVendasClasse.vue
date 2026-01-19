<template>
    <v-card :height="height" :loading="loading">
        <v-card-title>
            <v-toolbar
                elevation="0"
                dense>
                <v-toolbar-title>Vendas x Classes</v-toolbar-title>
                <v-spacer></v-spacer>
                <v-btn icon @click="openVendaClasse" elevation="0">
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
                            <v-toolbar-title>Vendas por Classe</v-toolbar-title>                          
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
                                <template v-slot:[`item.VALOR`]="{ item }">
                                    <money class="text-right" readonly :value="item.VALOR"></money>
                                </template>
                            </v-data-table>
                        </v-card-text>
                    </v-card>
                </v-dialog>
            </v-toolbar>
        </v-card-title>
        <dx-pie-chart
            id="pie"
            :data-source="grafico.valores"
            @legend-click="legendClickHandler($event)">
            <dx-series
                argument-field="nome"
                value-field="area">
                <dx-label :visible="true" :format="customLabel">
                    <dx-connector v-once :visible="true" />
                </dx-label>
            </dx-series>
            <dx-size
                v-once
                :height="280" />
            <dx-legend
                vertical-alignment="top"
                horizontal-alignment="center"
                item-text-position="right" />
        </dx-pie-chart>
    </v-card>
</template>

<script>
import Service from '@/services/CRMService'
import DxPieChart, { DxConnector } from 'devextreme-vue/pie-chart';
import { DxSeries, DxLabel, DxSize, DxLegend } from 'devextreme-vue/chart';
import JsonExcel from 'vue-json-excel'

export default {
    name: 'CardVendasClasse',

    components: {
        DxPieChart, DxConnector, DxSeries, DxSize, DxLabel, DxLegend, JsonExcel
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
                campobase: 'nome'
            },
            tabela: {
                headers: [
                    {text: 'Classe', align: 'start', sortable: true, value: 'BM_DESC'},
                    {text: 'Total', align: 'end', sortable: true, value: 'VALOR'},
                ],
                dados: [],
                search: '',
                loading: false
            },
            popup: false
        }
    },

    methods: {
        getVendasClasse() {
            this.loading = true
            Service.getGraficoVendasClasses(null, this.vendedor, this.nucleo).then(resp => {
                if (!resp.data.erro) {
                    this.grafico.valores = resp.data.dados
                }
            }).finally(() => {
                this.loading = false
            })
        },

        openVendaClasse() {
            this.popup = true
            this.tabela.loading = true
            Service.getGraficoVendasClasses(true,this.vendedor, this.nucleo).then(resp => {
                if (!resp.data.erro && resp.data.dados.length > 0) {
                    this.tabela.dados = resp.data.dados
                }
                this.tabela.loading = false
            })
        },

        customLabel(value) {
            return value.toLocaleString('pt-BR');
        },  

        legendClickHandler(e) {
            let series = null
            let arg = e.target;

            series = e.component.getAllSeries()[0].getPointsByArg(arg)[0]
            
            if (series.isVisible()) {
                series.hide();
            } else {
                series.show();
            }   
        },
    },

    beforeMount() {
        this.getVendasClasse()
    },

    watch: {
        vendedor: function(val, oldVal) {
            if (val != oldVal) {
                this.getVendasClasse()
            }
        },
        nucleo: function(val, oldVal) {
            if (val != oldVal) {
                this.getVendasClasse()
            }
        }
    }
}
</script>