<template>
    <base-card
        class="mr-2" 
        :height="cardHeight"
        :width="cardWidth"
        :loading="loading">
        <template v-slot:header>
            <slot name="header"></slot>
        </template>
        <template v-slot:subheader>
            <slot name="subheader"></slot>
        </template>        
        <template>
            <slot></slot>
        </template>
        <template v-slot:acoes>
            <slot name="acoes"></slot>
        </template>
        <v-sheet 
            v-if="temIcone && !loading"
            class="etiqueta"
            :color="cor">
            <v-icon
                size="30">
                {{icone}}
            </v-icon>
        </v-sheet>
    </base-card>
</template>

<script>
import BaseCard from './BaseCard'

export default {
    name: 'StatusCard',
    components: {
        BaseCard
    },
    props: {
        icone: {
            type: String,
            default: null
        },
        cor: {
            type: String,
            default: 'white'
        },
        cardHeight: {
            type: String,
            default: 'auto'
        },
        cardWidth: {
            type: String,
            default: 'auto'
        },
        loading: {
            type: Boolean,
            default: false
        }           
    },
    computed: {
        temIcone() {
            return this.$props.icone && this.$props.cor
        }
    },
}
</script>

<style scoped>
    .etiqueta {
        float: right;
        height: 40px;
        width: 40px;
        right: -20px;
        position: absolute;
        box-shadow: 0px 0px 1px;
        top: 35px;
        background-color: antiquewhite;
        animation-name: cssAnimation;
        animation-duration:0.2s;
        animation-iteration-count: 2;
        animation-timing-function:ease-in-out;
        animation-fill-mode: forwards;
    }

    @keyframes cssAnimation {
        from {
            transform: rotatey(0deg) scale(1) skew(0deg) translate(0);
        }
        to {
            transform: rotatey(-360deg) scale(1) skew(0deg) translate(0);
        }
    }
    .v-icon {
        height: 100%;
        width: 100%;
    }
</style>