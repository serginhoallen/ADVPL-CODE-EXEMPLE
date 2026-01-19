<template>
    <div>
        <v-card min-height="140px" shaped>
            <v-container fluid>
                <v-form ref="formFiltros">
                    <v-row justify="center" align="center">
                        <v-col cols="2">
                            <v-text-field label="Produto" v-model="filtros.produto" dense></v-text-field>
                        </v-col>
                        <v-col cols="5">
                            <v-autocomplete
                                small-chips
                                clearable
                                chips
                                dense
                                multiple
                                label="Fabricante"
                                v-model="filtros.fabricante"
                                :items="filtros.fornecedores"
                                item-text="A2_NOME"
                                item-value="A2_COD"
                            />
                        </v-col>
                        <v-col cols="4">
                            <v-autocomplete
                                small-chips
                                clearable
                                chips
                                dense
                                multiple
                                label="Classe"
                                v-model="filtros.classe"
                                :items="filtros.classes"
                                item-text="Z4_DESC"
                                item-value="Z4_CODIGO"
                            />
                        </v-col>
                        <v-col>
                            <v-checkbox v-model="filtros.negativos" label="Prev. Negativas" dense true-value="T"/>
                        </v-col>
                    </v-row>
                    <v-row>
                        <v-col>
                            <v-autocomplete
                                small-chips
                                clearable
                                chips
                                dense
                                multiple
                                label="Grupo"
                                v-model="filtros.grupo"
                                :items="filtros.grupos"
                                item-text="BM_DESC"
                                item-value="BM_GRUPO"
                            />
                        </v-col>
                        <v-col>
                            <v-autocomplete
                                small-chips
                                clearable
                                chips
                                dense
                                multiple
                                label="Tipo de Produto"
                                v-model="filtros.tipo"
                                :items="filtros.tipos"
                                item-text="X5_DESCRI"
                                item-value="X5_CHAVE"
                            />
                        </v-col>
                        <v-col cols="1">
                            <v-select
                                dense
                                v-model="filtros.giro"
                                label="Giro de Estoque"
                                :items="[7, 15, 30]"
                                :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            />
                        </v-col>
                        <v-col cols="3">
                            <v-select
                                dense
                                v-model="filtros.dias"
                                label="Dias"
                                :items="[7, 15, 30]"
                                :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            />
                        </v-col>
                        <v-col cols="1">
                            <v-select
                                dense
                                v-model="filtros.comprador"
                                label="Comprador"
                                clearable
                                :items="['ALEX','DIEGO','PATRICIA','VINICIUS']"
                            />
                        </v-col>
                        <v-col>
                            <v-btn small color="secondary" dark @click="aplicarFiltro">
                                <v-icon dark left>mdi-magnify</v-icon>Aplicar filtro
                            </v-btn>
                        </v-col>
                    </v-row>
                </v-form>
            </v-container>
        </v-card>
        <v-card shaped class="my-4">
            <v-container fluid>
                <v-row>
                    <v-col class="listaConsulta">
                        <v-data-table
                            :loading="loading"
                            :headers="headers"
                            :items="dados"
                            dense
                            disable-pagination
                        >
                            <template v-slot:[`item.QTD_MEDIA_30`]="{item}">
                                {{ Number(item.QTD_MEDIA_30).toFixed(2) }}
                            </template>
                            <template v-slot:[`item.QTD_MEDIA_15`]="{item}">
                                {{ Number(item.QTD_MEDIA_15).toFixed(2) }}
                            </template>
                            <template v-slot:[`item.QTD_MEDIA_7`]="{item}">
                                {{ Number(item.QTD_MEDIA_7).toFixed(2) }}
                            </template>
                            <template v-slot:[`item.PREDICAO`]="{item}">
                                {{ Number(item.PREDICAO).toFixed(2) }}
                            </template>
                        </v-data-table>
                    </v-col>
                </v-row>
            </v-container>
        </v-card>
    </div>
</template>

<script>
import Service from "@/services/ComprasService";
import Helpers from "@/services/HelpersService";

export default {
    name: "PredicaoCompra",
    data: () => {
        return {
            filtros: {
                produto: null,
                fabricante: null,
                comprador: null,
                classe: null,
                grupo: null,
                tipo: null,
                giro: null,
                dias: null,
                negativos: null,
                fornecedores: [],
                tipos: [],
                grupos: [],
                classes: [],
            },
            loading: false,
            dados: [],
            headers: [
                {
                    text: "Código",
                    value: "CODIGO",
                    sortable: true,
                },
                {
                    text: "Produto",
                    value: "DESCRICAO",
                    sortable: true,
                },
                {
                    text: "Fabricante",
                    value: "FABRICANTE",
                    sortable: true,
                },
                {
                    text: "Tipo",
                    value: "TIPO",
                    sortable: true,
                },
                {
                    text: "Classe",
                    value: "CLASSE",
                    sortable: true,
                },
                {
                    text: "Grupo",
                    value: "GRUPO",
                    sortable: true,
                },
                {
                    text: "Comprador",
                    value: "COMPRADOR",
                    sortable: true,
                },
                {
                    text: "Vendas(30 dias)",
                    value: "QTD_MEDIA_30",
                    sortable: true,
                    align: "end",
                    width: '150px'
                },
                {
                    text: "Vendas(15 dias)",
                    value: "QTD_MEDIA_15",
                    sortable: true,
                    align: "end",
                    width: '150px'
                },
                {
                    text: "Vendas(7 dias)",
                    value: "QTD_MEDIA_7",
                    sortable: true,
                    align: "end",
                    width: '150px'
                },
                {
                    text: "Projeção",
                    value: "PREDICAO",
                    sortable: true,
                    align: "end",
                },
                {
                    text: "Cobertura",
                    value: "COBERTURA",
                    sortable: true,
                    align: "end",
                },
            ],
        };
    },
    methods: {
        async aplicarFiltro() {
            if (!this.$refs.formFiltros.validate()) {
                return;
            }
            this.loading = true;
            const response = await Service.getPredicao(
                this.filtros.produto,
                this.filtros.fabricante,
                this.filtros.tipo,
                this.filtros.grupo,
                this.filtros.classe,
                this.filtros.giro,
                this.filtros.dias,
                this.filtros.negativos,
                this.filtros.comprador
            );
            if (response.status == 200) {
                this.dados = response.data.dados;
            }
            this.loading = false;
        },
        async carregaCombos() {
            let response = null;
            response = await Helpers.comboFornecedores();
            if (response.status == 200) {
                this.filtros.fornecedores = response.data.dados;
            }
            response = await Helpers.comboTipoProduto();
            if (response.status == 200) {
                this.filtros.tipos = response.data.dados;
            }
            response = await Helpers.comboGrupoProduto();
            if (response.status == 200) {
                this.filtros.grupos = response.data.dados;
            }
            response = await Helpers.comboClasseProduto();
            if (response.status == 200) {
                this.filtros.classes = response.data.dados;
            }
        },
    },
    mounted() {
        this.carregaCombos();
    },
};
</script>s