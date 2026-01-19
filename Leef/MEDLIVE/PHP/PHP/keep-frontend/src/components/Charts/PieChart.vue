<template>
    <dx-pie-chart
        id="pie"
        :data-source="areas.valores"
        @point-click="pointClickHandler($event)"
        @legend-click="legendClickHandler($event)">
        <dx-series
            argument-field="nome"
            value-field="area">
            <dx-label :visible="true">
                <dx-connector
                :visible="true"
                :width="1"
                />
            </dx-label>
        </dx-series>
        <dx-size
            :height="Number(height)"
            :width="Number(width)"
        />
        <dx-legend
            vertical-alignment="top"
            horizontal-alignment="center"
            item-text-position="right">
        </dx-legend>
    </dx-pie-chart>
</template>

<script>
import DxPieChart, { DxSize, DxSeries, DxLegend, DxLabel, DxConnector } from 'devextreme-vue/pie-chart';

export default {
    name: 'PieChart',
    props: {
        areas: {
            type: Object
        },
        height: {
            type: String
        },
        width: {
            type: String
        }
    },
    components: {
        DxPieChart,
        DxSize,
        DxSeries,
        DxLegend,
        DxLabel,
        DxConnector
    }
}
</script>

<style scoped>
    #pie {
        height: 200px;
    }

    #pie * {
        margin: 0 auto;
    }
</style>

