<template>
    <dx-chart
        id="chart"
        :data-source="dados.valores">
        <dx-size
            :height="Number(height)"
            :width="Number(width)"
        />
        <dx-common-series-settings
            type="line"
            :argument-field="dados.campobase"
        />
        <dx-series
            v-for="metrica in dados.metricas"
            :key="metrica.value"
            :value-field="metrica.value"
            :name="metrica.name"
        />
        <dx-legend
            vertical-alignment="top"
            horizontal-alignment="center"
            item-text-position="right"
        />
        <dx-tooltip :enabled="true" :visible="true"/>
    </dx-chart>
</template>

<script>
import { DxChart,  DxCommonSeriesSettings, DxLegend,  DxSeries,  DxTooltip, DxSize } from 'devextreme-vue/chart';

export default {
    name: 'LineChart',
    props: {
        dados: { 
            type: Object,
            default: () => {}
        },
        height: {
            type: String
        },
        width: {
            type: String
        }
    },
    components: {
        DxChart,
        DxCommonSeriesSettings,
        DxLegend,
        DxSeries,
        DxTooltip,
        DxSize
    }
}
</script>