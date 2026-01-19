<template>
    <v-container fluid>
        <dx-data-grid
            :data-source="dataSource"
            :show-borders="true"
            :remote-operations="true"
            :allow-column-resizing="true"
            :allow-column-reordering="false"
            :repaint-changes-only="true"
            :word-wrap-enabled="true"
            :column-auto-width="true"
            :max-heigth="'100%'"
        >
            <dx-editing
                :allow-updating="true"
                :allow-adding="true"
                :allow-deleting="true"
                mode="cell"
            />
            <dx-scrolling column-rendering-mode="virtual" mode="select"/>
            <dx-column-chooser :enabled="true"/>
            <dx-remote-operations :sorting="true" :paging="true" :filtering="true"/>
            <dx-filter-row :visible="true"/>
            <dx-column
                caption="Filial"
                data-field="filial"
                data-type="string"
                :allow-filtering="true"
                width="80"
            >
                <dx-required-rule />
            </dx-column>
            <dx-column
                caption="Código"
                data-field="codigo"
                data-type="string"
                :allow-filtering="true"
            >
                <dx-required-rule />
            </dx-column>
            <dx-column
                caption="Cód. Licitasys"
                data-field="cod_licitasys"
                data-type="string"
                :allow-filtering="true"
                width="80"
            >
                <dx-required-rule />
            </dx-column>
            <dx-column
                caption="Descrição"
                data-field="descricao"
                data-type="string"
                :allow-filtering="true"
                width="400"
            >
                <dx-required-rule />
            </dx-column>
            <dx-column
                caption="Tabela"
                data-field="tabela"
                data-type="string"
                :allow-filtering="true"
                width="80"
            />
            <dx-column
                caption="Tabela ICM"
                data-field="idtabela_icm"
                data-type="string"
                :allow-filtering="true"
                width="150"
            >
                <dx-lookup
                    :data-source="tabelas_icm"
                    value-expr="id"
                    display-expr="tributacao"
                />
            </dx-column>
            <dx-column
                caption="Classe"
                data-field="classe"
                data-type="string"
                :allow-filtering="true"
                width="250"
                :lookup="{dataSource: classes, valueExpr: 'Z4_DESC', displayExpr: 'Z4_DESC' }"
            />
            <dx-column
                caption="SubClasse"
                data-field="subclasse"
                data-type="string"
                :allow-filtering="true"
                width="150"
                :lookup="{dataSource: subclasses, valueExpr: 'Z5_DESC', displayExpr: 'Z5_DESC' }"
            />
            <dx-column
                caption="Vlr. Compra"
                data-field="compra"
                data-type="number"
                format="currency"
                :allow-filtering="true"
                width="80"
            />
            <dx-column
                caption="Fornecedor"
                data-field="fornecedor"
                data-type="string"
                :allow-filtering="true"
                width="150"
                :lookup="{dataSource: fornecedores, valueExpr: 'A2_NOME', displayExpr: 'A2_NOME' }"
            />
            <dx-column
                caption="Grupo"
                data-field="grupo"
                data-type="string"
                :allow-filtering="true"
            />
            <dx-column
                caption="ICMS Compra"
                data-field="icms_compra"
                data-type="number"
                :allow-filtering="true"
                width="110"
            />
            <dx-column
                caption="Margem C."
                data-field="mc"
                data-type="number"
                :allow-filtering="true"
                width="100"
            />
            <dx-column
                caption="Registro"
                data-field="registro"
                data-type="string"
                :allow-filtering="true"
                width="120"
            />
            <dx-column
                caption="Unid. Medida"
                data-field="unidade"
                data-type="string"
                :allow-filtering="true"
                width="110"
                :lookup="{dataSource: unidades, valueExpr: 'AH_UNIMED', displayExpr: 'AH_DESCPO' }"
            />
            <dx-column
                caption="Unid. Medida 2"
                data-field="unidade2"
                data-type="string"
                :allow-filtering="true"
                width="110"
                :lookup="{dataSource: unidades, valueExpr: 'AH_UNIMED', displayExpr: 'AH_DESCPO' }"
            />
            <dx-column
                caption="Qtd. Embalagem"
                data-field="qtd_embalagem"
                data-type="number"
                :allow-filtering="true"
                width="100"
            />
            <dx-paging :page-size="30"/>
            <dx-pager :show-page-size-selector="true" :allowed-page-sizes="[8, 30, 50]"/>
        </dx-data-grid>
    </v-container>
</template>

<script>
import {
    DxDataGrid,
    DxColumn,
    DxPaging,
    DxPager,
    DxFilterRow,
    DxRemoteOperations,
    DxColumnChooser,
    DxScrolling,
    DxEditing,
    DxRequiredRule,
    DxLookup
} from "devextreme-vue/data-grid";
import CustomStore from "devextreme/data/custom_store";

import Service from "@/services/LicitacaoService";
import Helpers from '@/services/HelpersService';

export default {
    name: "ManutencaoProdutos",
    components: {
        DxDataGrid,
        DxColumn,
        DxPager,
        DxPaging,
        DxFilterRow,
        DxRemoteOperations,
        DxColumnChooser,
        DxScrolling,
        DxEditing,
        DxRequiredRule,
        DxLookup
    },

    data: () => {
        return {
            dataSource: null,
            tabelas_icm: [],
            unidades: [],
            classes: [],
            subclasses: [],
            fornecedores: []
        }
    },

    methods: {
        loadDataAux() {
            Service.getTabelasICM().then(res => {
                if (res.status == 200) {
                    this.tabelas_icm = res.data.dados
                }
            })
            Helpers.comboClasseProduto().then(res => {
                this.classes = res.data.dados
            })
            Helpers.comboSubClasseProduto().then(res => {
                this.subclasses = res.data.dados
            })
            Helpers.comboUnidadesMedida().then(res => {
                this.unidades = res.data.dados
            })
            Helpers.comboFornecedores().then(res => {
                this.fornecedores = res.data.dados
            })
        },

        setClasse(object) {
            console.log(object)
        }
    },

    mounted() {
        this.dataSource = new CustomStore({
            key: 'id',
            load: (loadOptions) => {
                let order;
                let semapaginacao =
                    loadOptions.dataField !== undefined || loadOptions.isLoadingAll;

                if (loadOptions.sort) {
                    order = loadOptions.sort[0].selector;
                    if (loadOptions.sort[0].desc) {
                        order += "|desc";
                    }
                }
                try {
                    return Service.getLicitacaoProdutos(
                        loadOptions.skip / loadOptions.take + 1,
                        loadOptions.take,
                        JSON.stringify(loadOptions.filter),
                        order,
                        JSON.stringify(loadOptions.totalSummary)
                    ).then(resp => {
                        return {
                            data: resp.data.dados.data,
                            totalCount: semapaginacao ? resp.data.dados.length : resp.data.dados.total,
                            summary: [resp.data.dados.total]
                        };
                    });
                } catch (error) {
                    throw new Error("Data Loading Error");
                }
            },
            insert: (values) => Service.addLicitacaoProdutos(values),
            update: (key, values) => { 
                let o = null 
                if (values.classe != undefined && values.classe != '') {
                    o = this.classes.filter(i => {return i.Z4_DESC == values.classe})
                    values.classe = o[0].Z4_DESC
                    values.recno_sz4 = o[0].R_E_C_N_O_
                }
                if (values.subclasse != undefined && values.subclasse != '') {
                    o = this.subclasses.filter(i => {return i.Z5_DESC == values.subclasse})
                    values.subclasse = o[0].Z5_DESC
                    values.recno_sz5 = o[0].R_E_C_N_O_
                }
                if (values.fornecedor != undefined && values.fornecedor != '') {
                    o = this.fornecedores.filter(i => {return i.A2_NOME == values.fornecedor})
                    values.fornecedor = o[0].A2_NOME
                    values.recno_sa2 = o[0].R_E_C_N_O_
                }
                return Service.editLicitacaoProdutos(key, values)
            },
            remove: (key) => Service.deleteLicitacaoProdutos(key)
        });
        this.loadDataAux()
    }
}
</script>
