<template>
    <v-card
        :width="width"
        :height="height"
        :min-height="110"
        :loading="loading">
        <v-card-title v-if="$slots.header">
            <slot name="header"></slot>
        </v-card-title>
        <v-card-subtitle v-if="$slots.subheader">
            <slot name="subheader"></slot>
        </v-card-subtitle>        
        <slot></slot>
        <v-card-actions v-if="$slots.acoes">
            <slot name="acoes"></slot>
        </v-card-actions>
    </v-card>
</template>

<script>
export default {
    inheritAttrs: true,
    name: 'BaseCard',
    props:{
        width: {
            type: String,
            default: 'auto'            
        },
        height: {
            type: String,
            default: 'auto'         
        },
        loading: {
            type: Boolean,
            default: false
        }
    }
}
</script>

<style>
    .v-card__title {
        font-size: 18px;
        padding-top: 5px;
        padding-bottom: 0px;
    }
    .v-card__subtitle {
        padding-bottom: 0px;
    }
    .v-card__actions {
        font-size: 12px;
        padding-bottom: 0px;
    }
    .dxc-item {        
        font-weight:bold !important
    }
</style>