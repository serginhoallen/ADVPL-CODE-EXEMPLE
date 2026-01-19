<template>
   <status-card
        icone="mdi-bed-outline"
        cor="yellow"
        :loading="loading">
        <template v-slot:header>
            <p class="text-h6">Potencial de leitos</p>
        </template>
        <template v-slot:subheader>
            <div style="display: flex;" class="black--text">
                <div class="potencial_leitos">
                    <b class="font-weight-medium">{{ leitosPerc }}%</b>
                    <p style="font-size:10px">atingido</p>
                </div>
                <div class="potencial_leitos ml-5">
                    <b class="font-weight-medium">{{ leitosCarteira }} / {{ leitosTotal }}</b>
                    <p style="font-size:10px">em carteira/total</p>
                </div>
            </div>
        </template>
    </status-card>
</template>

<script>
import Service from '@/services/CRMService'
import StatusCard from '@/components/StatusCard'

export default {
    name: 'CardPotencialLeitos',

    components: {
        StatusCard
    },

    props: {
        vendedor: { default: null },
        nucleo: { default: null },
    },

    data: () => {
        return {
            loading: false,
            leitosTotal: 0,
            leitosCarteira: 0,
            leitosPerc: 0, 
        }
    },

    methods: {
        getLeitos() {
            this.loading = true
            Service.getDadosLeitos(this.vendedor, this.nucleo).then(resp => {
                if (!resp.data.erro && resp.data.dados.length > 0) {
                    const dados = resp.data.dados[0]
                    this.leitosTotal = dados.leitos_total
                    this.leitosCarteira = dados.leitos_atende
                    this.leitosPerc = Math.trunc((this.leitosCarteira / this.leitosTotal) * 100)
                }
            }).finally(() => {
                this.loading = false
            })
        },
    },

    beforeMount() {
        this.getLeitos()
    },

    watch: {
        vendedor: function(val, oldVal) {
            if (val != oldVal) {
                this.getLeitos()
            }
        },
        nucleo: function(val, oldVal) {
            if (val != oldVal) {
                this.getLeitos()
            }
        }
    }
}
</script>