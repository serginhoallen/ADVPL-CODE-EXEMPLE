<template>
    <v-card :height="height" :loading="loading">
        <v-card-title>
            <v-toolbar dense elevation="0" :height="30">
                <v-toolbar-title>Últimas NF de Devolução</v-toolbar-title>
            </v-toolbar>
        </v-card-title>
        <v-simple-table dense class="tabela_nfs_devolucao" :height="height-35">
            <thead>
                <th>Nº Nota</th>
                <th>Cliente</th>
                <th>Motivo</th>
                <th>Valor</th>
                <th></th>
            </thead>
            <tbody>
                <tr v-for="(nf, i) in nfsDevolucao" :key="i">
                    <td>{{ nf.FT_NFORI }}</td>
                    <td>{{ nf.cliente.A1_NOME }}</td>
                    <td>{{ nf.motivo_obj.valor}} </td>
                    <td>{{ Number(nf.VLRCONT).toFixed(2).toString().replace('.',',') }} </td>
                    <td>
                        <v-btn x-small icon :href="'http://consultas.medlive.local/consultanf/processa.php?nota='+nf.FT_NFORI.trim()+'&serie=1&tipo=Saida'" target="_blank">
                            <v-icon color="red" >mdi-open-in-new</v-icon>
                        </v-btn>
                    </td>
                </tr>
                <tr v-if="nfsDevolucao.length == 0">
                    <td colspan="4" class="text-center">Nenhum registro encontrado!</td>
                </tr>
            </tbody>
        </v-simple-table>
    </v-card>
</template>

<script>
import Service from '@/services/CRMService'

export default {
    name: 'CardUltimasDevolucoes',

    props: {
        height: { default: 'auto' },
        vendedor: { default: null },
        nucleo: { default: null }
    },

    data: () => {
        return {
            loading: false,
            nfsDevolucao: []
        }
    },

    methods: {
        getNfsDevolucao() {
            this.loading = true,
            Service.getNfsDevolucao(this.vendedor, this.nucleo).then(resp => {
                if (!resp.data.erro && resp.data.dados.length > 0) {
                    this.nfsDevolucao = resp.data.dados
                }
            }).finally(() => {
                this.loading = false
            })
        },
    },

    beforeMount() {
        this.getNfsDevolucao()
    },

    watch: {
        vendedor: function(val, oldVal) {
            if (val != oldVal) {
                this.getNfsDevolucao()
            }
        },
        nucleo: function(val, oldVal) {
            if (val != oldVal) {
                this.getNfsDevolucao()
            }
        }
    }
}
</script>