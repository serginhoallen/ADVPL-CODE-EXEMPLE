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
            :column-auto-width="false"
            :showScrollbar="'Always'"
            :useNative="false"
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
                caption="Código"
                data-field="produto.codigo"
                data-type="string"
                :allow-filtering="true"
                width="90"
                :lookup="{dataSource: produtos, valueExpr: 'codigo', displayExpr: 'codigo' }"
            >
                <dx-required-rule />
            </dx-column>
            <dx-column
                caption="Produto"
                data-field="produto.descricao"
                data-type="string"
                :allow-filtering="true"
                :allow-editing="false"
                width="250"
            />
            <dx-column
                caption="Cód. LicitaSys"
                data-field="produto.cod_licitasys"
                data-type="string"
                :allow-filtering="true"
                :allow-editing="false"
                width="250"
            />
            <dx-column
                caption="AC"
                data-field="ac"
                data-type="number"
                :allow-filtering="true"
                width="80"
            />
            <dx-column
                caption="AL"
                data-field="al"
                data-type="number"
                :allow-filtering="true"
                width="80"
            />
            <dx-column
                caption="AP"
                data-field="ap"
                data-type="number"
                :allow-filtering="true"
                width="80"
            />
            <dx-column
                caption="AM"
                data-field="am"
                data-type="number"
                :allow-filtering="true"
                width="80"
            />
            <dx-column
                caption="BA"
                data-field="ba"
                data-type="number"
                :allow-filtering="true"
                width="80"
            />
            <dx-column
                caption="CE"
                data-field="ce"
                data-type="number"
                :allow-filtering="true"
                width="80"
            />
            <dx-column
                caption="DF"
                data-field="df"
                data-type="number"
                :allow-filtering="true"
                width="80"
            />
            <dx-column
                caption="ES"
                data-field="es"
                data-type="number"
                :allow-filtering="true"
                width="80"
            />
            <dx-column
                caption="GO"
                data-field="go"
                data-type="number"
                :allow-filtering="true"
                width="80"
            />
            <dx-column
                caption="MA"
                data-field="ma"
                data-type="number"
                :allow-filtering="true"
                width="80"
            />
            <dx-column
                caption="MT"
                data-field="mt"
                data-type="number"
                :allow-filtering="true"
                width="80"
            />
            <dx-column
                caption="MS"
                data-field="ms"
                data-type="number"
                :allow-filtering="true"
                width="80"
            />
            <dx-column
                caption="MG"
                data-field="mg"
                data-type="number"
                :allow-filtering="true"
                width="80"
            />
            <dx-column
                caption="PA"
                data-field="pa"
                data-type="number"
                :allow-filtering="true"
                width="80"
            />
            <dx-column
                caption="PB"
                data-field="pb"
                data-type="number"
                :allow-filtering="true"
                width="80"
            />
            <dx-column
                caption="PR"
                data-field="pr"
                data-type="number"
                :allow-filtering="true"
                width="80"
            />
            <dx-column
                caption="PE"
                data-field="pe"
                data-type="number"
                :allow-filtering="true"
                width="80"
            />
            <dx-column
                caption="PI"
                data-field="pi"
                data-type="number"
                :allow-filtering="true"
                width="80"
            />
            <dx-column
                caption="RJ"
                data-field="rj"
                data-type="number"
                :allow-filtering="true"
                width="80"
            />
            <dx-column
                caption="RN"
                data-field="rn"
                data-type="number"
                :allow-filtering="true"
                width="80"
            />
            <dx-column
                caption="RS"
                data-field="rs"
                data-type="number"
                :allow-filtering="true"
                width="80"
            />
            <dx-column
                caption="RO"
                data-field="ro"
                data-type="number"
                :allow-filtering="true"
                width="80"
            />
            <dx-column
                caption="RR"
                data-field="rr"
                data-type="number"
                :allow-filtering="true"
                width="80"
            />
            <dx-column
                caption="SC"
                data-field="sc"
                data-type="number"
                :allow-filtering="true"
                width="80"
            />
            <dx-column
                caption="SP"
                data-field="sp"
                data-type="number"
                :allow-filtering="true"
                width="80"
            />
            <dx-column
                caption="SE"
                data-field="se"
                data-type="number"
                :allow-filtering="true"
                width="80"
            />
            <dx-column
                caption="TO"
                data-field="to"
                data-type="number"
                :allow-filtering="true"
                width="80"
            />
            <dx-paging :page-size="30"/>
            <dx-pager :show-page-size-selector="true" :allowed-page-sizes="[8, 30, 50]" />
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

import Service from '@/services/LicitacaoService'
import Helpers from '@/services/HelpersService'

export default {
    name: 'PreferenciaLicita',

    components: {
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
        // DxLookup
    },

    data() {
        return {
            dataSource: null,
            produtos: []
        }
    },

    methods: {
        loadData(loadOptions) {            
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
                return Service.getLicitacaoPreferencia(
                    loadOptions.skip / loadOptions.take + 1,
                    loadOptions.take,
                    JSON.stringify(loadOptions.filter),
                    order
                ).then(resp => {
                    return {
                        data: resp.data.dados.data,
                        totalCount: semapaginacao ? resp.data.dados.length : resp.data.dados.total
                    };
                });
            } catch (error) {
                throw new Error("Data Loading Error");
            }
        },

        carregar() {
            Helpers.comboLicitaProdutos().then(res => {
                this.produtos = res.data.dados
            })
        }
    },

    mounted() {
        this.carregar()
        this.dataSource = new CustomStore({
            key: 'id',
            load: this.loadData,
            insert: (values) => {
                let prod = this.produtos.filter(item => item.codigo == values.produto.codigo)
                values.idproduto = prod[0].id
                return Service.addLicitacaoPreferencia(values)
            },
            update: (key, values) => { 
                if (values.produto != undefined) {
                    let prod = this.produtos.filter(item => item.codigo == values.produto.codigo)
                    values.idproduto = prod[0].id
                }
                return Service.editLicitacaoPreferencia(key, values)
            },
            remove: (key) => Service.deleteLicitacaoPreferencia(key)
        })
    }
}
</script>

<style scoped>
</style>