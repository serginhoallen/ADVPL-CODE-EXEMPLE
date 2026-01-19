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
                                v-model="filtroProposta"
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

        <v-row v-if="visualizaCampos">
            <v-col>
                <v-card>
                    <!-- Cabeçalho com os dados da cotação -->
                    <v-card-title>
                        <v-container fluid>
                            <v-row dense style="justify-content: space-around">
                                <v-col
                                    cols="12"
                                    style="position: absolute; margin-left: 0; display: flex"
                                >
                                    <v-icon style="margin-right: 2px"
                                    >mdi-currency-usd-circle
                                    </v-icon
                                    >
                                    <h3>Cotação</h3>
                                </v-col>
                            </v-row>

                            <br/>

                            <v-row class="mt-2" dense style="justify-content: space-around">
                                <v-col cols="2">
                                    <h6><b>Proposta:</b> {{ cabecalho.idlicitasys }}</h6>
                                </v-col>
                                <v-col cols="4">
                                    <h6><b>Cliente:</b> {{ cabecalho.licitador }}</h6>
                                </v-col>
                                <v-col cols="3">
                                    <h6><b>CNPJ:</b> {{ cabecalho.cnpj }}</h6>
                                </v-col>
                                <v-col cols="1">
                                    <h6><b>UF:</b> {{ cabecalho.uf }}</h6>
                                </v-col>
                                <v-col cols="2">
                                    <h6><b>Processo:</b> {{ cabecalho.numero_edital }}</h6>
                                </v-col>
                            </v-row>

                            <v-row dense style="justify-content: space-around">
                                <v-col cols="3">
                                    <h6>
                                        <b>Data de lançamento:</b> {{ cabecalho.prazo_edital }}
                                    </h6>
                                </v-col>
                                <v-col cols="3">
                                    <h6><b>Data da disputa:</b> {{ cabecalho.dthr_certame }}</h6>
                                </v-col>
                                <v-col cols="3">
                                    <h6><b>Modalidade:</b> {{ cabecalho.modalidade }}</h6>
                                </v-col>
                                <v-col cols="3">
                                    <h6><b>URL:</b> {{ cabecalho.url_site }}</h6>
                                </v-col>
                            </v-row>

                            <v-row dense style="justify-content: space-around">
                                <v-col cols="2">
                                    <!-- v-model="filtroNroCasas" -->
                                    <v-text-field type="number" v-model="casasDecimais" dense clearable label="Número de casas" @input="buscaCotacoes"/>
                                </v-col>
                                <v-col cols="2">
                                    <v-btn color="secondary" @click="dlgFornecedores = true" :loading="salvando">
                                        <v-icon size="24" style="margin-right: 5px">mdi-content-save-move-outline</v-icon>
                                        Salvar cotação
                                    </v-btn>
                                </v-col>
                                <v-col cols="8">
                                    <v-btn color="secondary" @click="exportaPdf">
                                        <v-icon size="24" style="margin-right: 5px">mdi-file-document-outline</v-icon>
                                        Proposta
                                    </v-btn>
                                </v-col>
                            </v-row>
                            <v-divider style="margin-top: 15px"></v-divider>
                        </v-container>
                    </v-card-title>

                    <!-- Tabela com os registros das cotações -->
                    <v-data-table
                        dense
                        :show-select="true"
                        item-key="idcotacao_licitasys"
                        v-model="selecionados"
                        width="100%"
                        :items="cotacoes"
                        :headers="headersCotacoes"
                        :loading="loadingData"
                        :items-per-page="100"
                        loading-text="Carregando dados.."
                    >
                        <template v-slot:item.codigo_substituto="{ item }">
                            <v-edit-dialog
                                :return-value.sync="item.codigo_substituto"
                                @close="setColunasProduto(item); modalProdutos = false; item.codigo_substituto = produto.codigo"
                                @open="modalProdutos = true"
                            >
                                {{ item.codigo_substituto }}
                            </v-edit-dialog>
                        </template>
                        <template v-slot:item.produto.mc="{ item }">
                            <v-edit-dialog
                                v-if="cabecalho.modalidade == 'Fechado'"
                                :return-value.sync="item.produto.mc"
                                @save="recalculoItem(item)"
                            >
                                {{ item.produto.mc || 0 }}
                                <template v-slot:input>
                                    <v-text-field
                                        v-model="item.mc"
                                        label="Editar MC"
                                        single-line
                                        type="number"
                                    ></v-text-field>
                                </template>
                            </v-edit-dialog>
                            <span v-else>{{ item.produto.mc || 0 }}</span>
                        </template>
                        <template v-slot:item.valor_inicial="{ item }">
                            {{ Number(item.valor_inicial).toLocaleString() }}
                        </template>
                        <template v-slot:item.valor_minimo="{ item }">
                            {{ Number(item.valor_minimo).toLocaleString() }}
                        </template>
                        <template v-slot:item.valor_total_min="{ item }">
                            {{ Number(item.valor_total_min).toLocaleString() }}
                        </template>
                        <template v-slot:item.valor_total_max="{ item }">
                            {{ Number(item.valor_total_max).toLocaleString() }}
                        </template>
                    </v-data-table>
                </v-card>
            </v-col>
        </v-row>
        <v-dialog v-model="dlgFornecedores" width="800px" persistent>
            <v-card>
                <v-toolbar color="primary" dark dense>
                    <v-toolbar-title>Selecione os Fornecedores Credenciados</v-toolbar-title>
                </v-toolbar>
                <v-card-text>
                    <v-row class="py-4">
                        <v-autocomplete 
                            small-chips
                            multiple
                            label="Fornecedores Credenciados"
                            dense
                            :items="fornecedores"
                            item-text="A2_NOME"
                            item-value="R_E_C_N_O_"
                            v-model="forn_credenciados"
                        />
                    </v-row>
                </v-card-text>
                <v-card-actions class="pb-2 justify-center">
                    <v-btn color="success" dark @click="gerarCotacao" :loading="salvando">Gerar Cotação</v-btn>
                    <v-btn color="error" dark @click="dlgFornecedores = false">Cancelar</v-btn>
                </v-card-actions>
            </v-card>
        </v-dialog>
        <modal-produtos-licitacao v-model="modalProdutos" @item="setProduto"/>
        <v-snackbar dark :color="toast.color" v-model="toast.visible" multi-line>{{ toast.mensagem }}</v-snackbar>
    </v-container>
</template>

<script>
import Service from "@/services/CotacaoService";
import Helpers from '@/services/HelpersService';
import ModalProdutosLicitacao from "@/components/Shared/ModalProdutosLicitacao";

export default {
    name: "Cotacao",
    components: {
        ModalProdutosLicitacao,
    },
    
    methods: {
        buscaCotacoes() {
            this.loadingData = true;
            Service.getCotacoes(this.filtroProposta, this.casasDecimais, this.mc)
                .then((res) => {
                    this.cotacoes = res.data.dados;
                    this.cotacoesOriginal = JSON.parse(JSON.stringify(res.data.dados));
                    this.cabecalho = this.cotacoes.length > 0 ? this.cotacoes[0] : null;
                    this.totalCotacoes = res.data.dados.length;
                    this.visualizaCampos = true;
                    this.recalcularCasas()
                })
                .finally(() => {
                    this.loadingData = false;
                });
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
        setProduto(event) {
            this.produto = event
        },
        setColunasProduto(item) {
            item.codigo_substituto = this.produto.codigo;
            item.descricao = this.produto.descricao;
            item.compra = this.produto.compra;
            item.grupo = this.produto.grupo;
            item.mc = this.produto.mc;
            this.recalculoItem(item)
        },
        recalculoItem(item) {
            Service.recalcularItem(item).then(resp => {
                item.valor_minimo = resp.data.dados.valor_minimo
                item.valor_inicial = resp.data.dados.valor_inicial
                item.valor_inicial = this.arredondar(Number(item.valor_inicial), this.casasDecimais)
                item.valor_minimo = this.arredondar(Number(item.valor_minimo), this.casasDecimais, true)
            })
        },
        recalcularCasas() {
            this.cotacoes.forEach((item, index) => {
                try {
                    item.valor_inicial = this.arredondar(Number(this.cotacoesOriginal[index].valor_inicial), this.casasDecimais)
                    item.valor_minimo = this.arredondar(Number(this.cotacoesOriginal[index].valor_minimo), this.casasDecimais, true)
                    item.valor_total_min = this.arredondar(Number(this.cotacoesOriginal[index].valor_total_min), this.casasDecimais)
                    item.valor_total_max = this.arredondar(Number(this.cotacoesOriginal[index].valor_total_max), this.casasDecimais, true)
                    item.produto.compra = Number(this.cotacoesOriginal[index].produto.compra).toFixed(this.casasDecimais)
                    item.produto.mc = Number(this.cotacoesOriginal[index].produto.mc).toFixed(this.casasDecimais)
                } catch (e) {

                }
            })
        },
        async gerarCotacao() {
            this.salvando = true
            const response = await Service.gerarCotacao(this.casasDecimais, this.selecionados, this.forn_credenciados)
            if (response.status == 200) {
                this.toast.color = 'green'
                this.toast.mensagem = 'Cotação gerada com sucesso!'
            } else {
                this.toast.color = 'red'
                this.toast.mensagem = 'Falha na geração de cotação!'
            }
            this.toast.visible = true
            this.salvando = false
            this.dlgFornecedores = false
        },

        arredondar(num, casas = 1, cima = false) {
            const x = Math.pow(10, casas)
            if (cima) {
                Math.ceil(num * x) / x;
            }
            return Math.floor(num * x) / x;
        }
    },

    data() {
        return {
            produto: {
                codigo: null,
            },
            modalIndex: null,
            modalProdutos: false,
            html: "",
            win: "",
            moment: "",
            totalCotacoes: 0,
            filtroProposta: "",
            loadingData: false,
            cotacoes: [],
            selecionados: [],
            cotacoesOriginal: [],
            casasDecimais: 3,
            mc: 0,
            cabecalho: {},
            forn_credenciados: [],
            dlgFornecedores: false,
            fornecedores: [],
            headersCotacoes: [
                {
                    text: "Empresa",
                    align: "left",
                    sortable: true,
                    value: "produto.filial",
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
                    value: "quantidade",
                },
                {
                    text: "Cód. Original",
                    align: "center",
                    sortable: true,
                    value: "codigo_produto",
                },
                {
                    text: "Cód.",
                    align: "center",
                    sortable: true,
                    value: "codigo_substituto",
                },
                {
                    text: "Descritivo",
                    align: "left",
                    sortable: true,
                    value: "produto.descricao",
                },
                {
                    text: "Compra",
                    align: "right",
                    sortable: true,
                    value: "produto.compra",
                },
                {
                    text: "Grupo",
                    align: "left",
                    sortable: true,
                    value: "produto.grupo",
                },
                {
                    text: "MC",
                    align: "left",
                    sortable: true,
                    value: "produto.mc",
                },
                // {
                //   text: "Ref.",
                //   sortable: false,
                //   align: "center",
                //   value: "action",
                // },
                {
                    text: "Vlr. inicial",
                    sortable: false,
                    align: "center",
                    value: "valor_inicial",
                },
                {
                  text: "Vlr. total max",
                  sortable: false,
                  align: "center",
                  value: "valor_total_max",
                },
                {
                    text: "Vlr. mínimo",
                    sortable: false,
                    align: "center",
                    value: "valor_minimo",
                },
                {
                  text: "Vlr. total mín.",
                  sortable: false,
                  align: "center",
                  value: "valor_total_min",
                }
            ],
            visualizaCampos: false,
            salvando: false,
            toast: {
                visible: false,
                color: '',
                mensagem: ''
            }
        };
    },

    mounted() {
        Helpers.comboFornecedores().then(res => {
            this.fornecedores = res.data.dados
        })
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
