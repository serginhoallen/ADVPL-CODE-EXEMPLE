<template>
    <v-container fluid>
        <!-- Filtro para consultar proposta na tabela cotacao_licitasys -->
        <v-row>
            <div class="container-filtros">
                <div style="position: absolute; margin-left: 0; display: flex">
                    <v-icon>mdi-filter</v-icon>
                    <h2>Filtros</h2>
                </div>
                <v-container fluid class="mt-4">
                    <v-row dense style="justify-content: space-around">
                        <v-col cols="2">
                            <v-text-field
                                dense
                                clearable
                                v-model="proposta"
                                label="Proposta"
                            />
                        </v-col>
                        <v-col style="text-align: left" cols="10">
                            <v-btn small @click.stop="buscaCotacoes" :loading="loadingData">
                                <v-icon small>mdi-filter-plus</v-icon>
                                <span style="margin-left: 5px">Aplicar</span>
                            </v-btn>
                        </v-col>
                    </v-row>
                </v-container>
            </div>
        </v-row>

        <v-row v-if="items.length > 0">
            <v-col>
                <v-card>
                    <!-- Cabeçalho com os dados da cotação -->
                    <v-card-title>
                        <v-container fluid>
                            <v-row dense>
                                <v-col cols="12" style="position: absolute; margin-left: 0; display: flex">
                                    <v-icon style="margin-right: 2px">mdi-currency-usd-circle</v-icon>
                                    <h3>Cotação</h3>
                                </v-col>
                            </v-row>

                            <br>

                            <v-row class="mt-2" dense>
                                <v-col cols="2">
                                    <h6><b>Proposta:</b> {{ cabecalho.idlicitasys }}</h6>
                                </v-col>
                                <v-col cols="4">
                                    <h6><b>Cliente:</b> {{ cabecalho.cliente }}</h6>
                                </v-col>
                                <v-col cols="3">
                                    <h6><b>CNPJ:</b> {{ cabecalho.cnpj }}</h6>
                                </v-col>
                                <v-col cols="1">
                                    <h6><b>UF:</b> {{ cabecalho.uf }}</h6>
                                </v-col>
                                <v-col cols="2">
                                    <h6><b>Processo:</b> {{ cabecalho.processo }}</h6>
                                </v-col>
                            </v-row>

                            <v-row dense>
                                <v-col cols="3">
                                    <h6>
                                        <b>Data de lançamento:</b> {{ $moment(cabecalho.data_lancamento).format('DD/MM/YYYY HH:mm:ss') }}
                                    </h6>
                                </v-col>
                                <v-col cols="3">
                                    <h6><b>Data da disputa:</b> {{ $moment(cabecalho.data_disputa).format('DD/MM/YYYY HH:mm:ss') }}</h6>
                                </v-col>
                                <v-col cols="3">
                                    <h6><b>Modalidade:</b> {{ cabecalho.modalidade }}</h6>
                                </v-col>
                                <v-col cols="3">
                                    <h6><b>URL:</b> {{ cabecalho.url }}</h6>
                                </v-col>
                            </v-row>

                            <v-row dense>
                                <v-col cols="2">
                                    <h6>
                                        <b>Número de casas:</b> {{ cabecalho.numero_casas_decimais }}
                                    </h6>
                                </v-col>
                                <v-col cols="7" class="flex-row flex">
                                    <v-btn small color="secondary" @click="exportaPdf">
                                        <v-icon size="24" style="margin-right: 5px">mdi-file-document-outline</v-icon>
                                        Proposta
                                    </v-btn>
                                </v-col>
                                <v-col>
                                    <v-select
                                        dense
                                        clearable
                                        placeholder="Selecione a cotação"
                                        :items="cotacoes"
                                        v-model="cotacaoSel"
                                        prefix="Cotação "
                                        @input="filtraPorCotacao"
                                    />
                                </v-col>
                            </v-row>
                        </v-container>
                    </v-card-title>

                    <v-divider style="margin-top: 15px"></v-divider>

                    <!-- Tabela com os registros das cotações -->
                    <v-data-table
                        dense
                        item-key="idmedlive"
                        width="100%"
                        :items="tabela.dados"
                        :headers="tabela.headers"
                        :loading="loadingData"
                        :items-per-page="100"
                        v-if="cotacaoSel"
                        loading-text="Carregando dados.."
                    >
                        <template v-slot:item.qtde="{ item }">
                            {{ Number(item.qtde).toLocaleString() }}
                        </template>
                        <template v-slot:item.mc="{ item }">
                            {{ Number(item.mc).toLocaleString() }}
                        </template>
                        <template v-slot:item.valor_compra="{ item }">
                            {{ Number(item.valor_compra).toLocaleString() }}
                        </template>
                        <template v-slot:item.valor_inicial="{ item }">
                            {{ Number(item.valor_inicial).toLocaleString() }}
                        </template>
                        <template v-slot:item.valor_minimo="{ item }">
                            {{ Number(item.valor_minimo).toLocaleString() }}
                        </template>
<!--                        <template v-slot:item.codigo_substituto="props">-->
<!--                            <v-edit-dialog-->
<!--                                :return-value.sync="props.item.codigo_substituto"-->
<!--                                @close="setColunasProduto(props); modalProdutos = false; props.item.codigo_substituto = produto.codigo"-->
<!--                                @open="modalProdutos = true"-->
<!--                            >-->
<!--                                {{ props.item.codigo_substituto }}-->
<!--                            </v-edit-dialog>-->
<!--                        </template>-->
                    </v-data-table>
                </v-card>
            </v-col>
        </v-row>
<!--        <modal-produtos-licitacao v-model="modalProdutos" @item="setProduto"/>-->
<!--        <v-snackbar dark :color="toast.color" v-model="toast.visible" multi-line>{{ toast.mensagem }}</v-snackbar>-->
    </v-container>
</template>

<script>
import Service from "@/services/CotacaoService";
import ModalProdutosLicitacao from "@/components/Shared/ModalProdutosLicitacao";

export default {
    name: "CotacoesMedlive",
    components: {
        // ModalProdutosLicitacao,
    },
    data() {
        return {
            tabela: {
                headers: [
                    {
                        text: "Empresa",
                        align: "left",
                        sortable: true,
                        value: "empresa",
                    },
                    {
                        text: "Lote",
                        align: "center",
                        sortable: true,
                        value: "lote",
                    },
                    {
                        text: "Item",
                        align: "center",
                        sortable: true,
                        value: "item",
                    },
                    {
                        text: "Qtde.",
                        align: "right",
                        sortable: true,
                        value: "qtde",
                    },
                    {
                        text: "Cód. Original",
                        align: "center",
                        sortable: true,
                        value: "codigo_original",
                    },
                    {
                        text: "Cód.",
                        align: "center",
                        sortable: true,
                        value: "codigo",
                    },
                    {
                        text: "Descritivo",
                        align: "left",
                        sortable: true,
                        value: "descritivo",
                    },
                    {
                        text: "Compra",
                        align: "right",
                        sortable: true,
                        value: "valor_compra",
                    },
                    {
                        text: "MC",
                        align: "left",
                        sortable: true,
                        value: "mc",
                    },
                    {
                        text: "Vlr. inicial",
                        sortable: false,
                        align: "center",
                        value: "valor_inicial",
                    },
                    // {
                    //   text: "Vlr. total max",
                    //   sortable: false,
                    //   align: "center",
                    //   value: "action",
                    // },
                    {
                        text: "Vlr. mínimo",
                        sortable: false,
                        align: "center",
                        value: "valor_minimo",
                    },
                    // {
                    //   text: "Vlr. total mín.",
                    //   sortable: false,
                    //   align: "center",
                    //   value: "action",
                    // },
                ],
                dados: [],
                original: []
            },
            cabecalho: {},
            cotacoes: [],
            items: [],
            totalCotacoes: 0,
            proposta: null,
            cotacaoSel: null,
            loadingData: false
        };
    },
    methods: {
        buscaCotacoes() {
            this.loadingData = true;
            Service.getCotacaoMedlive(this.proposta)
                .then((res) => {
                    this.items = res.data.dados;
                    this.cotacoes = [...new Set(this.items.map(item => item.cotacao))].sort();
                    this.cabecalho = this.items.length > 0 ? this.items[0] : null;
                    this.recalcularCasas()
                })
                .finally(() => {
                    this.loadingData = false;
                });
        },
        filtraPorCotacao() {
            this.tabela.dados = this.items.filter((item) => item.cotacao == this.cotacaoSel)
            this.tabela.original = JSON.parse(JSON.stringify(this.tabela.dados));
            this.totalCotacoes = this.tabela.dados.length
        },
        exportaPdf() {
        },
        limpaProduto() {
            this.produto.codigo = "";
            this.produto.descricao = "";
            this.produto.compra = "";
            this.produto.grupo = "";
            this.produto.mc = "";
        },
        recalcularCasas() {
            this.tabela.dados.forEach((item, index) => {
                try {
                    item.valor_inicial = Number(this.cotacoesOriginal[index].valor_inicial).toFixed(this.cabecalho.numero_casas_decimais)
                    item.valor_minimo = Number(this.cotacoesOriginal[index].valor_minimo).toFixed(this.cabecalho.numero_casas_decimais)
                    item.produto.compra = Number(this.cotacoesOriginal[index].produto.compra).toFixed(this.cabecalho.numero_casas_decimais)
                    item.produto.mc = Number(this.cotacoesOriginal[index].produto.mc).toFixed(this.cabecalho.numero_casas_decimais)
                } catch (e) {

                }
            })
        }
    }
};
</script>

<style scoped>
div {
    -webkit-user-select: none; /* Chrome Todos / Safari Todos */
    -moz-user-select: none; /* Firefox Todos */
    -ms-user-select: none; /* IE 10+ */
    -o-user-select: none;
    user-select: none;
}

a {
    text-decoration: none;
    font-weight: 500;
    color: #0088a3;
}

span {
    margin-right: 5px;
    font-size: 15px;
}

.container-filtros {
    background-color: white;
    border-radius: 4px;
    color: black;
    margin: 11px;
    padding: 10px;
    width: 100%;
}

.filtros {
    display: flex;
    justify-content: space-around;
}
</style>
