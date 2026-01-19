<template>
    <v-dialog v-model="show" max-width="500px" persistent>
        <v-card>
            <v-toolbar color="primary" dark dense>
                <v-toolbar-title>Legendas</v-toolbar-title>
                <v-spacer />
                <v-btn icon small @click="show = false"><v-icon>mdi-close</v-icon></v-btn>
            </v-toolbar>
            <v-card-text class="align-center justify-center py-5">
                <v-row v-for="(item, i) in dados" :key="i" class="justify-center align-center">
                    <v-col cols="auto" class="py-2 px-0 ">
                        <v-icon  small :color="item.color">{{ item.icon || 'mdi-circle' }}</v-icon>
                    </v-col>
                    <v-col class="py-1 pl-3 ">
                        <span class="text title justify-center align-center">{{ item.text }}</span>
                    </v-col>
                </v-row>
            </v-card-text>
        </v-card>
    </v-dialog>
</template>

<script>

export default {
    name: 'DlgLegendas',
    props: {
        value: Boolean,
        dados: Array
    },
    data() {
        return {
            
        }
    },
    computed: {
        show: {
            get() {
                return this.value
            },
            set(value) {
                this.$emit('input', value)
            }
        }
    }
}
</script>

<style scoped>
    .v-card {
        display: flex !important;
        flex-direction: column;
    }
    .v-card__text {
        flex-grow: 1;
        overflow: auto;
    }
</style>
