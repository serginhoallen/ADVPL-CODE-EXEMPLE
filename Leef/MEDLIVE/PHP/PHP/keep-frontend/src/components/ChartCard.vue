<template>
    <base-card
        :height="cardHeight"
        :width="cardWidth">
        <template v-slot:header>
            <slot name="header"></slot>
        </template>
        <template>
            <line-chart
                v-if="tipo == 'linha'"
                :dados="dados"
                :width="chartWidth"
                :height="chartHeight">
            </line-chart>
            <pie-chart
                v-if="tipo == 'pizza'"
                :areas="dados"
                :height="chartHeight"
                :width="chartWidth">
            </pie-chart>
            <bar-chart
                v-if="tipo == 'barra'"
                :areas="dados"
                :height="chartHeight"
                :width="chartWidth"               
                :argumentfield="argumentfield"
            >
            </bar-chart>
        </template>
    </base-card>
</template>

<script>
import BaseCard from './BaseCard'
import LineChart from './Charts/LineChart'
import PieChart from './Charts/PieChart'
import BarChart from './Charts/BarChart'

export default {
    inheritAttrs: false,
    name: 'ChartCard',
    props: {
        dados: {
            type: Object,
            default: () => {}
        },
        tipo: {
            type: String,
            default: 'linha'
        },
        argumentfield: {
            type: String,
        },
        cardHeight: {
            type: String,
            default: 'auto'
        },
        cardWidth: {
            type: String,
            default: 'auto'
        }, 
        chartHeight: {
            type: String,
            default: 'auto'
        },
        chartWidth: {
            type: String,
            default: 'auto'
        }            
    },
    components: {
        BaseCard,
        LineChart,
        PieChart,
        BarChart
    }
}
</script>

<style scoped>
    .v-card__title {
        font-size: 18px;
        padding-bottom: 0px;
    }
</style>