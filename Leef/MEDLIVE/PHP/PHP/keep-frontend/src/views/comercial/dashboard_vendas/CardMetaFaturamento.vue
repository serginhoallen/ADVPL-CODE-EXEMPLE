<template>
    <status-card
        icone="mdi-flag-variant"
        cor="orange"
        :loading="loading">
        <template v-slot:header>
            <p class="text-h6">Meta Faturamento</p>
        </template>
        <template v-slot:subheader>
            <money readonly class="subtitle-1 font-weight-medium" :value="Number(metaMes)"></money>
            <span>(Atingido: {{ percAtingido }}%)</span>
        </template>
        <template v-slot:acoes>
        <v-btn icon @click="getMeta">
                <v-icon color="blue" size="20">mdi-refresh</v-icon>
            </v-btn>
        </template>
    </status-card>
</template>

<script>
import Service from '@/services/CRMService'
import StatusCard from '@/components/StatusCard'

export default {
    name: 'CardMetaFaturamento',

    components: {
        StatusCard
    },

    props: {
        vendedor: { default: null },
        nucleo: { default: null }
    },

    data: () => {
        return {
            loading: false,
            metaMes: 0,
            faturadoMes: 0,
            devolucoesMes: 0
        }
    },

    methods: {
        getMeta() {
            this.loading = true
            Service.getMetaVendedor(this.vendedor ?? this.$store.state.usuario.vendedor, this.nucleo).then(resp => {
                if (!resp.data.erro && resp.data.dados.length > 0) {
                    this.metaMes = 0
                    resp.data.dados.forEach(i => {
                        this.metaMes += Number(i.meta)
                    })
                }
            }).finally(() => {
                this.loading = false
            })
        },
        getVendas() {
            Service.getDadosVendas(null, this.vendedor, this.nucleo, this.mes).then(resp => {
                if (!resp.data.erro) {
                    this.faturadoMes = resp.data.dados.faturamentomes
                    this.devolucoesMes = resp.data.dados.devolucao
                }
            });
        },

        carregar() {
            this.getMeta()
            this.getVendas()
        }
    },

    computed: {
        percAtingido() {
            if (this.faturadoMes == 0 || this.metaMes == 0) {
                return 0
            }
            let valor = (this.totalLiquido / this.metaMes) * 100
            return Number(valor).toFixed(2)
        },
        totalLiquido() {
            if (this.faturadoMes == 0) {
                return 0
            }
            return this.faturadoMes - this.devolucoesMes
        }
    },

    beforeMount() {
        this.getMeta()
        this.getVendas()
    },

    watch: {
        vendedor: function(val, oldVal) {
            if (val != oldVal) {
                this.carregar()
            }
        },
        nucleo: function(val, oldVal) {
            if (val != oldVal) {
                this.carregar()
            }
        }
    }
}
</script>