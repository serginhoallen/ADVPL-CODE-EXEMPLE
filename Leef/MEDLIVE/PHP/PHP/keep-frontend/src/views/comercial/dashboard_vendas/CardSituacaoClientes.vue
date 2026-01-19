<template>
    <v-card :height="height" :loading="loading">
        <v-card-title>
            <v-toolbar v-once elevation="0" dense :height="30">                            
                Situação de Clientes                                                      
            </v-toolbar>
        </v-card-title>
        <dx-chart
            id="bar"
            :data-source="dadosSituacaoClientes.valores"        
            @legend-click="legendClickHandler($event)">
            <dx-common-series-settings
                argument-field="mes"
                type="bar"
                hover-mode="allArgumentPoints"
                selection-mode="allArgumentPoints"/>         
            <dx-series  
                v-for="(item, i) of dadosSituacaoClientes.legendas" 
                :value-field="item.valuefield" 
                :name="item.name" 
                v-bind:key="i">
                <dx-label :format="customLabel" />
            </dx-series>                  
            <dx-size
                :height="250"/>
            <dx-legend   
                :customizeText="upperText"         
                orientation="vertical"            
                vertical-alignment="top"            
                item-text-position="right"
                horizontalAlignment="left" />
            <dx-tooltip v-once :enabled="true" />
        </dx-chart>
    </v-card>
</template>

<script>
import Service from '@/services/CRMService'
import DxChart, { DxSeries, DxLabel, DxSize, DxLegend, DxCommonSeriesSettings, DxTooltip } from 'devextreme-vue/chart';

export default {
    name: 'CardSituacaoClientes',

    components: {
        DxChart, DxSize, DxSeries, DxLabel, DxLegend, DxCommonSeriesSettings, DxTooltip
    },

    props: {
        height: { default: 'auto' },
        vendedor: { default: null },
        nucleo: { default: null }
    },

    data: () => {
        return {
            loading: false,
            dadosSituacaoClientes: {},
        }
    },

    methods: {
        getSituacaoClientes() {
            this.loading = true
            Service.getSituacaoClientes(this.vendedor, this.nucleo).then(resp => {
                if (!resp.data.erro && resp.data.dados.length > 0) {
                    let totais = {
                        totNovo: 0,
                        totCad: 0,
                        totAtivo: 0,
                        totInativando: 0,
                        totInativo: 0,
                        totReativ: 0,
                        totBloqueado: 0    
                    }
                    const situacaoClientes = resp.data.dados
                    situacaoClientes.forEach(item => {
                        totais.totNovo += item.novo
                        totais.totCad += item.cadastrado
                        totais.totAtivo += item.ativo
                        totais.totInativando += item.inativando
                        totais.totInativo += item.inativo
                        totais.totReativ += item.reativado
                        totais.totBloqueado += item.bloqueado
                    }); 
                    const legendas = [
                        {
                            valuefield: "novo",
                            name: "Novos",
                            total: totais.totNovo
                        },
                        {
                            valuefield: "cadastrado",
                            name: "Cadastrados",
                            total: totais.totCad
                        },
                        {
                            valuefield: "ativo",
                            name: "Ativos",
                            total: totais.totAtivo
                        },
                        {
                            valuefield: "inativando",
                            name: "Inativando",
                            total: totais.totInativando
                        },
                        {
                            valuefield: "inativo",
                            name: "Inativo",
                            total: totais.totInativo
                        },
                        {
                            valuefield: "reativado",
                            name: "Reativados",
                            total: totais.totReativ
                        },
                        {
                            valuefield: "bloqueado",
                            name: "Bloqueados",
                            total: totais.totBloqueado
                        }
                    ]
                    this.dadosSituacaoClientes = {
                        valores: situacaoClientes,
                        legendas: legendas
                    }
                }
            }).finally(() => {
                this.loading = false
            })
        },
        
        upperText(item){
            return item.seriesName.toUpperCase()                        
        },

        legendClickHandler(e) {
            let series = null
            series = e.target
            if (series.isVisible()) {
                series.hide();
            } else {
                series.show();
            }   
        },

        customLabel(value) {
            return value.toLocaleString('pt-BR');
        },
    },

    beforeMount() {
        this.getSituacaoClientes()
    },

    watch: {
        vendedor: function(val, oldVal) {
            if (val != oldVal) {
                this.getSituacaoClientes()
            }
        },
        nucleo: function(val, oldVal) {
            if (val != oldVal) {
                this.getSituacaoClientes()
            }
        }
    }
}
</script>