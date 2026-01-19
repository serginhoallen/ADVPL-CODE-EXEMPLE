<template>
    <v-dialog v-model="show" max-width="700px" persistent>
        <v-card>
            <v-toolbar color="primary" dark dense>
                <v-toolbar-title>Confirmação</v-toolbar-title>
            </v-toolbar>
            <v-card-text class="align-center justify-center py-2">
                <slot></slot>
            </v-card-text>
            <v-card-actions class="pb-2 justify-center">
                <v-btn color="success" dark @click="$emit('result', true); show = false">Confirmar</v-btn>
                <v-btn color="error" dark @click="$emit('result', false); show = false">Cancelar</v-btn>
            </v-card-actions>
        </v-card>
    </v-dialog>
</template>

<script>
export default {
    name: 'ConfirmDialog',
    props: {
        value: Boolean
    },
    data() {
        return {}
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
