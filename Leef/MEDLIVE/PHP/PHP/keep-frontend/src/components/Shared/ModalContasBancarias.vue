<template>
    <v-dialog v-model="show" max-width="700px">
        <v-toolbar color="green" dark>
            <v-toolbar-title>Seleção de Conta Bancária</v-toolbar-title>
            <v-spacer></v-spacer>
            <v-text-field                
                v-model="contas.search"
                prepend-icon="mdi-magnify"
                label="Buscar"                
                single-line                    
                hide-details 
                dense
            />
        </v-toolbar>
        <v-data-table
            :headers="contas.headers"
            :items="contas.dados"
            :search="contas.search" 
            :loading="contas.loading"
            @click:row="selecionado">
        </v-data-table>
    </v-dialog>
</template>

<script>
import Helpers from '@/services/HelpersService'
export default {
    name: 'ModalContasBancarias',
    props: {
        value: Boolean
    },
    data() {
        return {
            contas: {
                headers: [
                    {text: 'Operação', align: 'start', sortable: true, value: 'EE_OPER'},
                    {text: 'Cód. Banco', align: 'start', sortable: true, value: 'EE_CODIGO'},
                    {text: 'Agência', align: 'start', sortable: true, value: 'EE_AGENCIA'},
                    {text: 'Conta', align: 'start', sortable: true, value: 'EE_CONTA'}
                ],
                dados: [],
                search: '',
                loading: false
            }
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
    },
    methods: {
        async carregar() {
            this.contas.loading = true
            const response = await Helpers.comboContasBancarias()
            if (response.status == 200) {
                this.contas.dados = response.data.dados
            }
            this.contas.loading = false
        },
        selecionado(event) {           
            this.$emit('item', {
                banco: event.EE_CODIGO,
                agencia: event.EE_AGENCIA,
                conta: event.EE_CONTA
            })
            this.show = false
        }
    },
    mounted() {
        this.carregar() 
    }
}
</script>
