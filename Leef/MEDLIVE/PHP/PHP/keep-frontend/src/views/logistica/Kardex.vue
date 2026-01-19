<template>
    <v-container fluid>
        <v-card shaped elevation="1">
            <v-toolbar dense elevation="1" color="secondary" dark height="35">
                <v-toolbar-title>Filtros</v-toolbar-title>
            </v-toolbar>
            <v-card-text>
                <v-form ref="formFiltro">
                    <v-row class="my-0">
                        <v-col cols="1">
                            <v-select 
                                label="Filial"
                                v-model="filial"
                                dense
                                :items="['0101','0105']"
                                :rules="[$store.state.rules.requiredString]"
                            />
                        </v-col>
                        <v-col>
                            <v-autocomplete 
                                dense 
                                v-model="produto"
                                label="Produto"
                                :items="comboProdutos"
                                item-text="B1_DESC"
                                item-value="B1_COD"
                                :loading="loading"
                                :filter="filterObject"
                                :rules="[$store.state.rules.requiredString]"
                            >
                                <template v-slot:item="data">
                                    {{ data.item.B1_COD + ' - ' + data.item.B1_DESC }}
                                </template>
                                <template v-slot:selection="data">
                                    {{ data.item.B1_COD + ' - ' + data.item.B1_DESC }}
                                </template>
                            </v-autocomplete>
                        </v-col>
                        <v-col cols="2">
                            <v-text-field label="Armazém" v-model="armazem" dense :rules="[$store.state.rules.requiredString]"/>
                        </v-col>
                        <v-col cols="2">
                            <v-text-field label="Lote" v-model="lote" dense />
                        </v-col>
                    </v-row>
                    <v-row class="my-0">
                        <v-col cols="3">
                            <v-text-field type="date" label="Data Inicial" v-model="dataini" dense :rules="[$store.state.rules.requiredString]"/>
                        </v-col>
                        <v-col cols="3">
                            <v-text-field type="date" label="Data Final" v-model="datafim" dense />
                        </v-col>
                        <v-col cols="auto">
                            <v-btn small color="primary" @click="filtrar">Aplicar</v-btn>
                        </v-col>
                    </v-row>
                </v-form>
            </v-card-text>
        </v-card>
        <!-- Datatables -->
        <v-row>
            <v-col cols="6">
                <v-card elevation="1">
                    <v-toolbar dense elevation="1" height="35" color="blue" dark>
                        <v-toolbar-title><span>Protheus</span></v-toolbar-title>
                    </v-toolbar>
                    <v-data-table 
                        dense
                        :items="kardexProtheus"
                        :headers="headersProtheus"
                        :loading="filtering"
                        @click:row="buscaCorrespondente('P', $event)"
                        :item-class.sync="aplicarItemClass"
                    >
                        <template v-slot:top>
                            <div class="row totais">
                                <v-col>Entradas: {{ entradasProtheus }}</v-col>
                                <v-col>Saídas: {{ saidasProtheus }}</v-col>
                                <v-col>Saldo: {{ entradasProtheus - saidasProtheus }}</v-col>
                            </div>
                        </template>
                        <template v-slot:[`item.data`]="{ item }">
                            {{ $moment(item.data).format('DD/MM/YYYY') }}
                        </template>
                        <template v-slot:[`item.saldo`]="{ item }">
                            <!-- <strong :class="validar(item, 'protheus')">{{ item.saldo }}</strong> -->
                            <strong>{{ item.saldo }}</strong>
                        </template>
                        <template v-slot:[`item.quantidade`]="{ item }">
                            <strong>{{ item.quantidade }}</strong>
                        </template>
                    </v-data-table>
                </v-card>
            </v-col>
            <v-col cols="6">
                <v-card elevation="1">
                    <v-toolbar dense elevation="1" height="35" color="red" dark>
                        <v-toolbar-title>Spark</v-toolbar-title>
                    </v-toolbar>
                    <v-data-table 
                        dense
                        :items="kardexSpark"
                        :headers="headersSpark"
                        :loading="filtering"
                        @click:row="buscaCorrespondente('S', $event)"
                        :item-class.sync="aplicarItemClass"
                    >
                        <template v-slot:top>
                            <div class="row totais">
                                <v-col>Entradas: {{ entradasSpark }}</v-col>
                                <v-col>Saídas: {{ saidasSpark }}</v-col>
                                <v-col>Saldo: {{ entradasSpark - saidasSpark }}</v-col>
                            </div>
                        </template>
                        <template v-slot:[`item.data`]="{ item }">
                            {{ $moment(item.data).format('DD/MM/YYYY') }}
                        </template>
                        <template v-slot:[`item.saldo`]="{ item }">
                            <strong>{{ item.saldo }}</strong>
                        </template>
                        <template v-slot:[`item.quantidade`]="{ item }">
                            <strong>{{ item.quantidade }}</strong>
                        </template>
                    </v-data-table>
                </v-card>
            </v-col>
        </v-row>
    </v-container>
</template>

<script>
import Helpers from '@/services/HelpersService'
import Service from '@/services/LogisticaService'

export default {
    name: 'KardexPage',

    data: () => {
        return {
            loading: false,
            filtering: false,
            comboProdutos: [],
            produto: null,
            lote: null,
            dataini: null,
            datafim: null,
            filial: '0101',
            armazem: '01',
            kardexProtheus: [],
            kardexSpark: [],
            headersProtheus: [
                { text: 'Data', align: 'start', sortable: true, value:"data" },
                { text: 'Lote', align: 'start', sortable: true, value:"lote" },
                { text: 'Operação', align: 'start', sortable: true, value:"operacao" },
                { text: 'Documento', align: 'start', sortable: true, value:"documento" },
                // { text: 'NumSeq', align: 'start', sortable: true, value:"numseq" },
                // { text: 'Custo', align: 'end', sortable: true, value:"custo" },
                // { text: 'Usuário', align: 'start', sortable: true, value:"usuario" },
                // { text: 'Validade', align: 'start', sortable: true, value:"validade" }, 
                { text: 'Origem', align: 'start', sortable: true, value:"origem" },
                { text: 'Quant.', align: 'end', sortable: true, value:"quantidade" },
                { text: 'Saldo', align: 'end', sortable: true, value:"saldo" },

            ],
            headersSpark: [
                { text: 'Data', align: 'start', sortable: true, value:"data" },
                { text: 'Lote', align: 'start', sortable: true, value:"lote" },
                { text: 'Operação', align: 'start', sortable: true, value:"operacao" },
                { text: 'Documento', align: 'start', sortable: true, value:"documento" },
                { text: 'Quantidade', align: 'start', sortable: true, value:"quantidade" },
                { text: 'Saldo', align: 'start', sortable: true, value:"saldo" },
            ],
            entradasProtheus: 0,
            saidasProtheus: 0,
            entradasSpark: 0,
            saidasSpark: 0
        }
    },

    methods: {
        filterObject(item, queryText, itemText) {
            return (
                item.B1_COD.toLocaleLowerCase().indexOf(queryText.toLocaleLowerCase()) > -1 || item.B1_DESC.toLocaleLowerCase().indexOf(queryText.toLocaleLowerCase()) > -1
            );
        },

        filtrar() {
            this.entradasSpark = 0
            this.saidasSpark = 0
            this.entradasProtheus = 0
            this.saidasProtheus = 0
            
            if (!this.$refs.formFiltro.validate()) return
            this.filtering = true
            Service.getKardexProtheus(this.filial, this.produto, this.armazem, this.dataini, this.datafim, this.lote).then((res) => {
                this.kardexProtheus = res.data.dados.protheus
                this.kardexSpark = res.data.dados.spark.kardex

                //Totais spark
                this.kardexSpark.forEach(i => {
                    if (i.operacao == 'Entrada') {
                        this.entradasSpark += i.quantidade
                    } else if (i.operacao == 'Saída') {
                        this.saidasSpark += Math.abs(i.quantidade)
                    }
                })

                //Totais Protheus
                this.kardexProtheus.forEach(i => {
                    if (i.origem == 'SD1') {
                        this.entradasProtheus += i.quantidade
                    } else if (i.origem == 'SD2') {
                        this.saidasProtheus += Math.abs(i.quantidade)
                    }
                })

                this.entradasProtheus += this.kardexProtheus[0].quantidade
            }).finally(() => {
                this.filtering = false
            })
        },

        validar(e, origem) {
            let correspondente = null
            if (origem == 'protheus') {
                correspondente = this.kardexSpark.find(i => {
                    return this.$moment(i.data).format('YYYYMMDD') == e.data && i.lote == e.lote && i.quantidade == e.quantidade
                })
                return correspondente ? '' : 'vermelho'
            }
        },

        buscaCorrespondente(origem, event) {
            const doc = Number(event.documento)
            let doc2 = null
            if (origem == 'P') {
                this.kardexProtheus.forEach(i => i.class = '')
                event.class = 'rowmarked' 
                this.kardexSpark.forEach(i => {
                    doc2 = Number(i.documento)
                    if (doc == doc2) {
                        i.class = 'rowmarked'
                    } else {
                        i.class = ''
                    }
                })
            } else {
                this.kardexSpark.forEach(i => i.class = '')
                event.class = 'rowmarked' 
                this.kardexProtheus.forEach(i => {
                    doc2 = Number(i.documento)
                    if (doc == doc2) {
                        i.class = 'rowmarked'
                    } else {
                        i.class = ''
                    }
                })
            }
            this.$forceUpdate()
        },

        aplicarItemClass(event) {
            return event.class
        }
    },

    mounted() {
        this.loading = true 
        Helpers.comboProdutos().then((res) => {
            this.comboProdutos = res.data.dados
        }).finally(() => {
            this.loading = false
        })
    }
}
</script>

<style scoped>
    div >>> .v-data-table th {
        font-size: 10px !important;
    }

    div >>> .v-data-table td {
        font-size: 10px !important;
    }

    .totais {
        color: gray;
        font-weight: bold;
        font-size: 13px;
        text-align: center;
    }

    .vermelho{
        color: red;
    }

    div >>> .v-data-table .rowmarked {
        background-color: rgb(182, 240, 180) !important;
    }
</style>