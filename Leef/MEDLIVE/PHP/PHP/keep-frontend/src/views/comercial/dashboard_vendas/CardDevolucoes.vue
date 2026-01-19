<template>
   <status-card
        icone="mdi-cash-refund"
        cor="gray"
        :loading="loading">
        <template v-slot:header>
            <p class="text-h6">Devoluções</p>
        </template>
        <template v-slot:subheader>
            <money readonly class="subtitle-1 font-weight-medium" :value="Number(devolucoesMes)"></money>
        </template>
    </status-card>
</template>

<script>
import Service from '@/services/CRMService'
import StatusCard from '@/components/StatusCard'

export default {
    name: 'CardDevolucoes',

    components: {
        StatusCard
    },

    props: {
        vendedor: { default: null },
        nucleo: { default: null },
        mes: { default: null }
    },

    data: () => {
        return {
            loading: false,
            devolucoesMes: 0
        }
    },

    methods: {
        getVendas() {
            this.loading = true
            Service.getDadosVendas(null, this.vendedor, this.nucleo, this.mes).then(resp => {
                if (!resp.data.erro) {
                    this.total = resp.data.dados.faturamentomes
                    this.devolucoesMes = resp.data.dados.devolucao
                }
            }).finally(() => {
                this.loading = false
            });
        },
    },

    beforeMount() {
        this.getVendas()
    },

    watch: {
        vendedor: function(val, oldVal) {
            if (val != oldVal) {
                this.getVendas()
            }
        },
        nucleo: function(val, oldVal) {
            if (val != oldVal) {
                this.getVendas()
            }
        },
        mes: function(val, oldVal) {
            if (val != oldVal) {
                this.getVendas()
            }
        }
    }
}
</script>