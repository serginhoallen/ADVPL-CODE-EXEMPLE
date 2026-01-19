<template>
    <v-container fluid>
        <!-- Filtro -->
        <v-row v-if="$store.getters.isGestor || $store.getters.isAdmin">
            <v-col>
                <v-autocomplete label="Vendedor" v-model="searchVendedor" :items="vendedores" item-text="A3_NOME" item-value="A3_COD" dense clearable @change="carregar"/> 
            </v-col>
            <v-col>
                <v-autocomplete label="Núcleos" v-model="searchNucleo" :items="nucleos" item-text="nome" item-value="idnucleo" dense clearable @change="carregar"/> 
            </v-col>
        </v-row>
        <v-layout row nowrap>
            <v-flex class="card-status">
                <status-card icone="mdi-account-check" cor="green">
                    <template v-slot:header>
                        <p>Clientes Ativos</p>
                    </template>
                    <p class="text-h2 text-center">{{ cabecalho.ativos || 0 }}</p>
                </status-card>
            </v-flex>

            <v-flex class="card-status">
                <status-card icone="mdi-account-alert" cor="yellow">
                    <template v-slot:header>
                        <p>Clientes Inativando</p>
                    </template>
                    <p class="text-h2 text-center">{{ cabecalho.inativando || 0 }}</p>
                </status-card>
            </v-flex>

            <v-flex class="card-status">
                <status-card icone="mdi-account-cancel" cor="red">
                    <template v-slot:header>
                        <p>Clientes Inativos</p>
                    </template>
                    <p class="text-h2 text-center">{{ cabecalho.inativos || 0 }}</p>
                </status-card>
            </v-flex>

            <v-flex class="card-status">
                <status-card icone="mdi-account-plus-outline" cor="orange">
                    <template v-slot:header>
                        <p>Clientes Sem Compra</p>
                    </template>
                    <p class="text-h2 text-center">{{ cabecalho.cadastrados || 0 }}</p>
                </status-card>
            </v-flex>

            <v-flex class="card-status">
                <status-card icone="mdi-account-cash-outline" cor="blue">
                    <template v-slot:header>
                        <p>Resultado Carteira</p>
                    </template>
                    <p class="text-h3 text-center" :class="(cabecalho.mediafat || 0) < 0 ? 'negativado' : 'positivado'">{{ Number(cabecalho.mediafat || 0).toFixed(2) }}%</p>
                </status-card>
            </v-flex>
        </v-layout>
        <v-row>
            <carteira-clientes :vendedor="searchVendedor" :nucleo="searchNucleo"/>
        </v-row>
    </v-container>
</template>

<script>
import Service from "@/services/CRMService";
import StatusCard from "@/components/StatusCard";
import CarteiraClientes from "@/views/comercial/CarteiraClientes"
import Helpers from '@/services/HelpersService'

export default {
    name: "GestaoCarteira",
    
    data: () => {
        return {
            loading: true,
            cabecalho: {},
            nucleos: [],
            vendedores: [],
            searchVendedor: null,
            searchNucleo: null
        };
    },
    
    components: {
        StatusCard,
        CarteiraClientes
    },

    methods: {
        async carregar() {
            this.loading = true
            this.setVendedor()
            const response = await Service.getDadosGestaoCarteira(this.searchVendedor, this.searchNucleo)
            if (response.status == 200) {
                this.cabecalho = response.data.dados
            }
        },

        carregaCombos() {
            Helpers.comboVendedores().then(res => {
                this.vendedores = res.data.dados
            })

            Helpers.comboNucleos().then(res => {
                this.nucleos = res.data.dados
            })
        },

        setVendedor() {
            if (!this.searchVendedor) {
                let usuario = JSON.parse(localStorage.usuario)
                this.searchVendedor = usuario.vendedor
            }
        }
    },

    mounted() {
        this.carregar()
        this.carregaCombos()
        this.setVendedor()
    },
};
</script>

<style scoped>
    .flex.card-status {
        width: 19%;
        max-width: 19%;
        flex-basis: 15%;
        margin: 10px;
    }

    .negativado {
        color: red;
        font-weight: bold;
    }

    .positivado {
        color: green;
        font-weight: bold;
    }
</style>

