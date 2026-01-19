<template>
    <v-dialog v-model="show" max-width="700px">
        <v-toolbar color="green" dark>
            <v-toolbar-title>Seleção de produtos de licitação</v-toolbar-title>
            <v-spacer></v-spacer>
            <v-text-field
                v-model="produtos.search"
                prepend-icon="mdi-magnify"
                label="Buscar"
                single-line
                hide-details
                dense
            />
        </v-toolbar>
        <v-data-table
            :headers="produtos.headers"
            :items="produtos.dados"
            :search="produtos.search"
            :loading="produtos.loading"
            @click:row="selecionado">
        </v-data-table>
    </v-dialog>
</template>

<script>
import Helpers from '@/services/HelpersService'
export default {
    name: 'ModalProdutosLicitacao',
    props: {
        value: Boolean
    },
    data() {
        return {
            produtos: {
                headers: [
                    {text: 'Código', align: 'start', sortable: true, value: 'codigo'},
                    {text: 'Descrição', align: 'start', sortable: true, value: 'descricao'},
                    {text: 'Compra', align: 'start', sortable: true, value: 'compra'},
                    {text: 'Grupo', align: 'start', sortable: true, value: 'grupo'},
                    {text: 'MC', align: 'start', sortable: true, value: 'mc'}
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
            this.produtos.loading = true
            const response = await Helpers.comboProdutosLicitacoes()
            if (response.status == 200) {
                this.produtos.dados = response.data.dados
            }
            this.produtos.loading = false
        },
        selecionado(event) {
            this.$emit('item', {
                codigo: event.codigo,
                descricao: event.descricao,
                compra: event.compra,
                grupo: event.grupo,
                mc: event.mc
            })
            this.show = false
        }
    },
    mounted() {
        this.carregar()
    }
}
</script>
