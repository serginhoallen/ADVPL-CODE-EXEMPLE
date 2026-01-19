/** 
    Card com as ultimas fichas de cadastro do vendeor
*/

<template>
    <v-card v-if="hideNoData ? this.lista.lenght > 0 : true">
        <v-card-title class="pt-3">
            <h5>Minhas Últimas Fichas</h5>
        </v-card-title>
        <v-card-text>
            <v-data-table 
                dense
                :loading="loading" 
                :items="lista" 
                :headers="headers"
            >
                <template v-slot:[`item.fantasia`]="{ item }">
                    <span>{{ item.fantasia || item.razao_social }} ({{ item.cnpjcpf }})</span>
                </template>
                <template v-slot:[`item.created_at`]="{ item }">
                    <span>{{ dataFormatada(item.created_at) }}</span>
                </template>
                <template v-for="(h, index) in chips" v-slot:[`item.${h.value}`]="{ item }">
                    <div :key="index">
                        <v-icon v-if="item[h.value] == 'S'" color="green" >mdi-check-circle</v-icon>
                        <v-icon v-else-if="item[h.value] == 'N'" color="red" >mdi-checkbox-blank-circle</v-icon>
                        <v-icon v-else-if="item[h.value] == null" color="orange" >mdi-alert-circle</v-icon>
                    </div>
                </template>
            </v-data-table>
        </v-card-text>
    </v-card>
</template>

<script>
import moment from 'moment'
import Service from '@/services/FichaClienteService'

export default {
    name: 'CardMinhasFichas',

    props: {
        hideNoData: { type: Boolean, default: false }
    },

    data: () => {
        return {
            lista: [],
            loading: false,
            headers: [
                { text: "Cliente", align: "start", sortable: true, value: "fantasia", type: 'text' },
                { text: "Cód Protheus", align: "start", sortable: true, value: "codigo_protheus", type: 'text' },
                { text: "Cadastro", align: "center", sortable: true, value: "liber_cadastro", type: 'chip' },
                { text: "Comercial", align: "center", sortable: true, value: "liber_comercial", type: 'chip' },
                { text: "Técnica", align: "center", sortable: true, value: "liber_tecnica", type: 'chip' },
                { text: "Fiscal", align: "center", sortable: true, value: "liber_fiscal", type: 'chip' },
                { text: "Financeira", align: "center", sortable: true, value: "liber_financeira", type: 'chip' },
                { text: "Data Sol.", align: "start", sortable: true, value: "created_at", type: 'text' }
            ]
        }
    },

    methods: {
        dataFormatada(data) {
            return moment(data).format('DD/MM/YYYY HH:mm')
        },
    },

    mounted() {
        Service.getUltimas().then(res => {
            this.lista = res.data.dados
        }).catch(err => {

        }).finally(() => {

        })
    },

    computed: {
        chips: function() {
            return this.headers.filter(i => {
                return i.type == 'chip'
            })
        }
    }
}
</script>