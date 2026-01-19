<template>
    <v-card :height="height" :loading="loading">
        <v-card-title>
            <v-toolbar dense elevation="0" :height="30">
                <v-toolbar-title>Chamados SAC em Aberto</v-toolbar-title>
            </v-toolbar> 
        </v-card-title>
        <v-simple-table class="tabela_chamados_sac" dense :height="height-35" >
            <thead>
                <th>Chamado</th>
                <th>Cliente</th>
                <th>Abertura</th>
                <th>Status</th>
                <th>NF</th>
            </thead>
            <tbody class="descricao_sac">
                <tr v-if="chamadosSac.length == 0">
                    <td colspan="9" align="center">Não há Chamados Abertos</td>
                </tr>
                <tr v-for="(chamado, i) in chamadosSac" :key="i" >
                    <td>{{ chamado.idsac }}</td>
                    <td>{{ chamado.cliente.A1_COD + '/' + chamado.cliente.A1_LOJA + ' - ' + chamado.cliente.A1_NOME }}</td>
                    <td>{{ $moment(chamado.created_at).format('DD/MM/YYYY HH:mm') }}</td>
                    <td>{{ chamado.status }}</td>
                    <td>{{ chamado.notasfiscais }}</td>
                </tr>
            </tbody>
        </v-simple-table>
    </v-card>
</template>

<script>
import Service from '@/services/CRMService'

export default {
    name: 'CardChamadosSac',

    props: {
        height: { default: 'auto' },
        vendedor: { default: null },
        nucleo: { default: null }
    },

    data: () => {
        return {
            loading: false,
            chamadosSac: [],
        }
    },

    methods: {
        getChamadosSac() {
            this.loading = true
            Service.getChamadosSac(this.vendedor, this.nucleo).then(resp => {
                this.chamadosSac = resp.data.dados
            }).finally(() => {
                this.loading = false
            })
        },
    },

    beforeMount() {
        this.getChamadosSac()
    },

    watch: {
        vendedor: function(val, oldVal) {
            if (val != oldVal) {
                this.getChamadosSac()
            }
        },
        nucleo: function(val, oldVal) {
            if (val != oldVal) {
                this.getChamadosSac()
            }
        }
    }
}
</script>