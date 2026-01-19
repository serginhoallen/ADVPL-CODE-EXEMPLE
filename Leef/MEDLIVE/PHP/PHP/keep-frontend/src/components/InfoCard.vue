<template>
    <base-card
        :height="cardHeight"
        :width="cardWidth">
        <div
            class="d-flex justify-center mt-5">
            <v-sheet
                elevation="2"
                color="red"
                height="40px"
                width="85%"
                class="box">
                <slot name="header"></slot>
            </v-sheet>
        </div>
        <v-main class="px-0 py-0">
            <slot></slot>
        </v-main>
    </base-card>
</template>

<script>
import BaseCard from './BaseCard'

export default {
    components: {
        BaseCard
    },
    props: {
        cardHeight: {
            type: String,
            default: 'auto'
        },
        cardWidth: {
            type: String,
            default: 'auto'
        }, 
    }    
}
</script>

<style scoped>
    .box {
        margin-top: -20px;
        text-align: center;
        color: white;
        padding-top: 8px;
    }
</style>