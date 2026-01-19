<template>
    <dx-chart
        id="bar"
        :data-source="areas.valores"        
        @point-click="pointClickHandler($event)"        
        >
        <dx-common-series-settings
        :argument-field="argumentfield"
        type="bar"
        hover-mode="allArgumentPoints"
        selection-mode="allArgumentPoints"
        >
        </dx-common-series-settings>           
        <dx-series  
            v-for="(item, i) of areas.legendas" 
                :value-field="item.valuefield" 
                :name="item.name + ': ' + item.total" 
                v-bind:key="i">
        </dx-series>                  
        <dx-size
            :height="Number(height)"
            :width="Number(width)"
        />
        <dx-legend   
            :customizeText="upperText"         
            orientation="vertical"            
            vertical-alignment="top"            
            item-text-position="right"
            horizontalAlignment="left">
        </dx-legend>
        <dx-tooltip enabled="true"></dx-tooltip>
    </dx-chart>
</template>

<script>
import DxChart, { DxSize, DxSeries, DxLegend, DxCommonSeriesSettings, DxTooltip } from 'devextreme-vue/chart';

export default {
    name: 'BarChart',
    props: {
        areas: {
            type: Object
        },
        height: {
            type: String
        },
        width: {
            type: String
        },
        argumentfield: {
            type: String
        },
    },
    components: {
        DxChart,
        DxSize,
        DxSeries,
        DxCommonSeriesSettings,
        DxLegend,
        DxTooltip        
    },    
    methods:{
        pointClickHandler(){
        },
        upperText(item){
            return item.seriesName.toUpperCase()                        
        }
    }
}
</script>

<style scoped>
    #bar {
        height: auto;
        width: auto;
    }

    #bar * {
        margin: 0 auto;
        margin-right: 5px;
    }
</style>

