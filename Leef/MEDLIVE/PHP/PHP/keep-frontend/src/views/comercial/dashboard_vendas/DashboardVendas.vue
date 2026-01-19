<template>
    <v-container fluid>
        <!-- Filtro -->
        <v-row v-if="$store.getters.isGestor || $store.getters.isAdmin">
            <v-col>
                <v-autocomplete label="Vendedor" v-model="searchVendedor" :items="vendedores" item-text="A3_NOME" item-value="A3_COD" dense clearable/> 
            </v-col>
            <v-col>
                <v-autocomplete label="Núcleos" v-model="searchNucleo" :items="nucleos" item-text="nome" item-value="idnucleo" dense clearable/> 
            </v-col>
        </v-row>
        <!-- Situacoes -->
        <v-row>
            <v-col>
                <card-meta-faturamento :vendedor="searchVendedor" :nucleo="searchNucleo"/>
            </v-col>            
            <v-col>
                <card-total-faturado :vendedor="searchVendedor" :nucleo="searchNucleo"/>
            </v-col>    
            <v-col>
                <card-devolucoes :vendedor="searchVendedor" :nucleo="searchNucleo"/>
            </v-col>
            <v-col>
                <card-total-vendas-dia :vendedor="searchVendedor" :nucleo="searchNucleo"/>
            </v-col>       
            <v-col>
                <card-pme :vendedor="searchVendedor" :nucleo="searchNucleo"/>
            </v-col>
            <v-col>
                <card-potencial-leitos :vendedor="searchVendedor" :nucleo="searchNucleo"/>
            </v-col>
        </v-row>

        <!-- Linha 2 -->
        <v-row>
            <v-col cols="3">
                <card-desempenho-vendas :height="350" :vendedor="searchVendedor" :nucleo="searchNucleo"/>
            </v-col>
            <v-col cols="3">
                <card-vendas-classe :height="350" :vendedor="searchVendedor" :nucleo="searchNucleo"/>
            </v-col>
            <v-col cols="6">
                <card-situacao-pedidos :height="350" :vendedor="searchVendedor" :nucleo="searchNucleo"/>
            </v-col>
        </v-row>  

        <!-- Linha 3-->
        <v-row>
            <v-col cols="6">
                <card-recorrencias :height="300" :vendedor="searchVendedor" :nucleo="searchNucleo"/>
            </v-col>
            <v-col cols="6">
                <card-situacao-clientes :height="300" :vendedor="searchVendedor" :nucleo="searchNucleo"/>
            </v-col>
        </v-row>
        
        <!-- Linha 4 -->
        <v-row>
            <v-col col="12">
               <card-carteira-clientes :height="320" :vendedor="searchVendedor" :nucleo="searchNucleo" />
            </v-col>
        </v-row>
        
        <!-- Linha 5 -->
        <v-row>
            <v-col cols="4">
                <card-ultimas-devolucoes height="250" :vendedor="searchVendedor" :nucleo="searchNucleo"/>
            </v-col>
            <v-col cols="8">
                <card-chamados-sac height="250" :vendedor="searchVendedor" :nucleo="searchNucleo"/>
            </v-col>
        </v-row> 
    </v-container>  
</template>


<script>
import Helpers from '@/services/HelpersService'
import CardSituacaoPedidos from '@/views/comercial/dashboard_vendas/CardSituacaoPedidos'
import CardDesempenhoVendas from '@/views/comercial/dashboard_vendas/CardDesempenhoVendas.vue'
import CardVendasClasse from '@/views/comercial/dashboard_vendas/CardVendasClasse.vue'
import CardRecorrencias from '@/views/comercial/dashboard_vendas/CardRecorrencias.vue'
import CardSituacaoClientes from '@/views/comercial/dashboard_vendas/CardSituacaoClientes.vue'
import CardCarteiraClientes from '@/views/comercial/dashboard_vendas/CardCarteiraClientes.vue'
import CardUltimasDevolucoes from '@/views/comercial/dashboard_vendas/CardUltimasDevolucoes.vue'
import CardChamadosSac from '@/views/comercial/dashboard_vendas/CardChamadosSac.vue'
import CardMetaFaturamento from '@/views/comercial/dashboard_vendas/CardMetaFaturamento.vue'
import CardTotalFaturado from '@/views/comercial/dashboard_vendas/CardTotalFaturado.vue'
import CardDevolucoes from '@/views/comercial/dashboard_vendas/CardDevolucoes.vue'
import CardTotalVendasDia from '@/views/comercial/dashboard_vendas/CardTotalVendasDia.vue'
import CardPme from '@/views/comercial/dashboard_vendas/CardPme.vue'
import CardPotencialLeitos from '@/views/comercial/dashboard_vendas/CardPotencialLeitos.vue'

export default {
    name: 'DashboardVendas',
    components: {
        CardSituacaoPedidos,
        CardDesempenhoVendas,
        CardVendasClasse,
        CardRecorrencias,
        CardSituacaoClientes,
        CardCarteiraClientes,
        CardUltimasDevolucoes,
        CardChamadosSac,
        CardMetaFaturamento,
        CardTotalFaturado,
        CardDevolucoes,
        CardTotalVendasDia,
        CardPme,
        CardPotencialLeitos
    },
    data: () => {
        return {
            menu: false,
            nucleos: [],
            vendedores: [],
            searchVendedor: null,
            searchNucleo: null
        }
    },
    mounted() {     
        this.carregaCombos()
    },
    methods: {               
        carregaCombos() {
            Helpers.comboVendedores().then(res => {
                this.vendedores = res.data.dados
            })

            Helpers.comboNucleos().then(res => {
                this.nucleos = res.data.dados
            })
        },

        
    }
}
</script>