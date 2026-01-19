    <template>
    <v-container fluid>
        <dx-data-grid
            ref="divergenciaGrid"
            :data-source="dataSource"
            :show-borders="true"
            :allow-column-resizing="true"
            :allow-column-reordering="false"
            :repaint-changes-only="true"
            :word-wrap-enabled="true"
            :column-auto-width="true"
            :height="height"
            :rowAlternationEnabled="true"
            @toolbar-preparing="onToolbarPreparing($event)"
            @row-prepared="rowPrepared"
        >
            <dx-scrolling column-rendering-mode="virtual" mode="virtual"/>
            <dx-column-chooser :enabled="true"/>
            <dx-filter-row :visible="true" />
            <dx-header-filter :visible="true" />
            <dx-export :enabled="true" />
            <dx-column
                caption="Cód. Produto"
                data-field="B1_COD"
                data-type="string"
                :max-width="90"
                :allow-filtering="true"
                :allow-header-filtering="false"
            />
            <dx-column
                caption="Produto"
                data-field="B1_DESC"
                data-type="string"
                :min-width="250"
                :allow-filtering="true"
                :allow-header-filtering="false"
            />
            <dx-column
                caption="Tipo"
                data-field="B1_TIPO"
                data-type="string"
                alignment="center"
                :min-width="50"
                :allow-filtering="true"
            />
            <dx-column
                v-if="!visualProduto"
                caption="Lote Protheus"
                data-field="LOTE_PROTHEUS"
                data-type="string"
                :allow-filtering="true"
            />
            <dx-column
                v-if="!visualProduto"
                caption="Lote Spark"
                data-field="LOTE_SPARK"
                data-type="string"
                :allow-filtering="true"
            />
            <dx-column
                v-if="!visualProduto && !visualValidade"
                caption="Validade"
                data-field="VALIDADE"
                data-type="date"
                :allow-filtering="true"
                :allow-header-filtering="false"
            />
            <dx-column
                v-if="visualValidade"
                caption="Validade Protheus"
                data-field="VALIDADE_PROTHEUS"
                data-type="date"
                :allow-filtering="true"
                :allow-header-filtering="false"
            />
            <dx-column
                v-if="visualValidade"
                caption="Validade Spark"
                data-field="VALIDADE_SPARK"
                data-type="date"
                :allow-filtering="true"
                :allow-header-filtering="false"
            />
            <dx-column
                v-if="visualValidade"
                caption="Divergente"
                data-field="DIVERGENCIA_VALIDADE"
                data-type="number"
                :allow-filtering="true"
                :allow-header-filtering="false"
            />
            <dx-column
                v-if="!visualProduto"
                caption="Saldo Protheus"
                data-field="SALDO_PROTHEUS"
                :allow-filtering="true"
                data-type="number"
                :allow-header-filtering="false"
            />
            <dx-column
                v-if="visualProduto"
                caption="Saldo Protheus"
                data-field="SALDO_SB2"
                :allow-filtering="true"
                data-type="number"
                :allow-header-filtering="false"
            />
            <dx-column
                v-if="visualProduto && !visualValidade"
                caption="Saldo Lote Protheus"
                data-field="SALDO_SB8"
                :allow-filtering="true"
                data-type="number"
                :allow-header-filtering="false"
            />
            <dx-column
                v-if="visualProduto && !visualValidade"
                caption="Saldo End Protheus"
                data-field="SALDO_SBF"
                :allow-filtering="true"
                data-type="number"
                :allow-header-filtering="false"
            />
            <dx-column
                v-if="!visualProduto"
                caption="Saldo Contábil"
                data-field="SALDO_CONTABIL"
                :allow-filtering="true"
                data-type="number"
                :allow-header-filtering="false"
            />
            <dx-column
                caption="Saldo Spark"
                data-field="SALDO_SPARK"
                :allow-filtering="true"
                data-type="number"
                :allow-header-filtering="false"
            />
            <dx-column
                v-if="visualProduto && !visualValidade"
                caption="Divergênte"
                data-field="DIVERGENTE"
                :allow-filtering="true"
                data-type="string"
                :allow-header-filtering="false"
            />
            <dx-column
                v-if="visualProduto && !visualValidade"
                caption="Divergênte Protheus"
                data-field="DIVERGENTE_PROTHEUS"
                :allow-filtering="true"
                data-type="string"
                :allow-header-filtering="false"
            />
            <dx-column
                v-if="!visualProduto && !visualValidade"
                caption="Saldo Geral"
                data-field="SALDO_GERAL"
                :allow-filtering="true"
                data-type="number"
                :allow-header-filtering="false"
            />
            <dx-column
                v-if="!visualValidade"
                caption="Valor"
                data-field="VALOR_TOTAL"
                data-type="number"
                :allow-filtering="true"
                format="currency"
                :allow-header-filtering="false"
            />
            <dx-summary>
                <dx-total-item
                    column="B1_COD"
                    summaryType="count">
                </dx-total-item>
                <dx-total-item
                    v-if="visualProduto && !visualValidade"
                    column="SALDO_SB2"
                    summary-type="sum"
                />
                <dx-total-item
                    v-if="!visualProduto && !visualValidade"
                    column="SALDO_PROTHEUS"
                    summary-type="sum"
                />   
                <dx-total-item
                    v-if="!visualValidade"
                    column="SALDO_SPARK"
                    summary-type="sum"
                />
                <dx-total-item
                    v-if="!visualProduto && !visualValidade"
                    column="SALDO_GERAL"
                    summary-type="sum"
                />
                <dx-total-item
                    v-if="!visualValidade"
                    column="VALOR_TOTAL"
                    summary-type="sum"
                    value-format="currency"
                /> 
            </dx-summary>
            <dx-paging :page-size="30" />
            <!-- <dx-pager :show-page-size-selector="true" :allowed-page-sizes="[8, 30, 50]" /> -->
        </dx-data-grid>
    </v-container>
</template>

<script>
import Service from "@/services/LogisticaService";

import {
    DxDataGrid,
    DxColumn,
    DxPaging,
    DxHeaderFilter,
    DxFilterRow,
    DxColumnChooser,
    DxScrolling,
    DxSummary,
    DxTotalItem,
    DxExport
} from "devextreme-vue/data-grid";

export default {
    name: "DivergenciaEstoque",
    components: {
        DxDataGrid,
        DxColumn,
        DxPaging,
        DxFilterRow,
        DxColumnChooser,
        DxScrolling,
        DxSummary,
        DxTotalItem,
        DxExport,
        DxHeaderFilter
    },
    data() {
        return {
            dataSource: [],
            loading: false,
            visualProduto: false,
            visualValidade: false,
            filtroEnderecar: false,
            filtrofilial: false,
            filtroApenasEnderecar: false
        };
    },
    computed: {
        height: function() {
            return window.innerHeight - 100;
        }
    },
    methods: {
        onToolbarPreparing(e) {
            e.toolbarOptions.items.push({
                location: 'before',
                widget: 'dxCheckBox',
                options: {
                    width: 150,
                    text: 'Análise por Produto',
                    onValueChanged: this.changeMode.bind(this)
                }
            })
            e.toolbarOptions.items.push({
                location: 'before',
                widget: 'dxCheckBox',
                options: {
                    width: 150,
                    text: 'Análise por Validade',
                    onValueChanged: this.changeModeV.bind(this)
                }
            })
            e.toolbarOptions.items.push({
                location: 'before',
                widget: 'dxCheckBox',
                options: {
                    width: 200,
                    text: 'Desconsiderar a classificar',
                    onValueChanged: this.filterEnderecar.bind(this)
                }
            })
            e.toolbarOptions.items.push({
                location: 'before',
                widget: 'dxCheckBox',
                options: {
                    width: 160,
                    text: 'Somente a Classificar',
                    onValueChanged: this.filterAEnderecar.bind(this)
                }
            })
            e.toolbarOptions.items.push({
                location: 'before',
                widget: 'dxCheckBox',
                options: {
                    width: 200,
                    text: 'Considerar Filial SP',
                    onValueChanged: this.filterFilial.bind(this)
                }
            })
            e.toolbarOptions.items.push({
                location: 'after',
                widget: 'dxButton',
                options: {
                    icon: 'refresh',
                    onClick: this.refreshDataGrid.bind(this)
                }
            })  
        },
        filterAEnderecar(e) {
            this.filtroApenasEnderecar = e.value
            this.refreshDataGrid();
        },

        filterEnderecar(e) {
            this.filtroEnderecar = e.value
            this.refreshDataGrid();
        },

        filterFilial(e) {
            this.filtrofilial = e.value
            this.refreshDataGrid();
        },

        changeMode(e) {
            this.visualProduto = e.value
            this.carregar()
        },
        changeModeV(e) {
            this.visualValidade = e.value
            this.carregar()
        },
        refreshDataGrid() {
            this.carregar()
        },
        rowPrepared(event) {
            if (event.rowType != 'data') return

            if (this.visualValidade) {
                if (event.data.VALIDADE_PROTHEUS != event.data.VALIDADE_SPARK) {
                    event.rowElement.style.color = 'blue'
                    event.rowElement.style.fontWeight = 'bold'
                }
            } else {
                if (event.data.NAOCLASSIFICADA > 0) {
                    event.rowElement.style.color = 'red'
                    event.rowElement.style.fontWeight = 'bold'
                }
            }
        },

        carregar() {
            return Service.getEstoques(null, null, null, null, this.visualProduto, this.filtroEnderecar, this.visualValidade, this.filtroApenasEnderecar, this.filtrofilial).then(resp => {
                this.dataSource = resp.data.dados
            }); 
        }
    },
    mounted() {
        this.carregar()
    }
}
</script>

<style>
    .dx-datagrid .dx-row > td {
        font-size:11px;
    }

    td[role=columnheader] {
        text-align: center!important ;
        vertical-align: text-top;
    }
</style>
