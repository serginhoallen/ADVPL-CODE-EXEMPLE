    <template>
    <v-container fluid>
        <dx-data-grid
            ref="divergenciaGrid"
            :data-source="dataSource"
            :show-borders="true"
            :remote-operations="true"
            :allow-column-resizing="true"
            :allow-column-reordering="false"
            :repaint-changes-only="true"
            :word-wrap-enabled="true"
            :column-auto-width="true"
            :height="height"
            :rowAlternationEnabled="true"
            @toolbar-preparing="onToolbarPreparing($event)"
        >
            <dx-scrolling column-rendering-mode="virtual" mode="virtual"/>
            <dx-column-chooser :enabled="true"/>
            <dx-remote-operations :sorting="true" :paging="true" :filtering="true" :group-paging="true" :summary="true" />
            <dx-filter-row :visible="true" />
            <dx-export :enabled="true" />
            <dx-column
                caption="Cód. Produto"
                data-field="B2_COD"
                data-type="string"
                :max-width="90"
                :allow-filtering="true"
            />
            <dx-column
                caption="Produto"
                data-field="produto.B1_DESC"
                data-type="string"
                :min-width="250"
                :allow-filtering="true"
            />
            <dx-column
                caption="Armazém"
                data-field="B2_LOCAL"
                data-type="string"
                :allow-filtering="true"
            />
            <dx-column
                caption="A Endereçar"
                data-field="B2_QACLASS"
                data-type="number"
                :allow-filtering="true"
            />
            <dx-column
                caption="Saldo"
                data-field="B2_QATU"
                data-type="number"
                :allow-filtering="true"
            />
            <dx-column
                v-if="abrirLote"
                caption="Lote"
                data-field="B8_LOTECTL"
                data-type="string"
                :allow-filtering="true"
            />
            <dx-column
                v-if="abrirLote"
                caption="Saldo Lote"
                data-field="B8_SALDO"
                data-type="number"
                :allow-filtering="false"
            />
            <dx-column
                v-if="abrirLote"
                caption="Validade Lote"
                data-field="B8_DTVALID"
                data-type="date"
                :allow-filtering="true"
            />
            <dx-column                
                caption="Ações"
                data-field="R_E_C_N_O_"
                data-type="number"
                cell-template="acoes"
                alignment="center"
                :allow-filtering="false"
                width="100"
            />
            
            <dx-summary>
                <dx-total-item
                    column="B2_COD"
                    summaryType="count"
                    showInColumn="B2_COD"
                    alignment="left">
                </dx-total-item>
                <dx-total-item
                    column="B2_QATU"
                    summary-type="sum"
                />
            </dx-summary>
            <dx-paging :page-size="30" />
            
            <template #acoes="{ data }">
                <v-btn x-small icon @click="openDialog(data)">
                    <v-icon small color="secondary">mdi-monitor-dashboard</v-icon>   
                </v-btn>
            </template>
        </dx-data-grid>
        <v-dialog v-model="dialog" max-width="700px" persistent>
            <v-card>
                <v-toolbar color="primary" dark dense>
                    <v-toolbar-title>Lotes ({{ produtoSel }})</v-toolbar-title>
                    <v-spacer />
                    <v-btn icon dark @click="dialog = false">
                        <v-icon>mdi-close</v-icon>
                    </v-btn>
                </v-toolbar>
                <v-card-text class="align-center justify-center py-2">
                    <v-data-table 
                        dense
                        :loading="loading"
                        :items="lotes"
                        :headers="headers"
                    >
                        <template v-slot:[`item.B8_DTVALID`]={item}>
                            {{ dateFormat(item.B8_DTVALID) }}
                        </template>
                        <template v-slot:[`item.B8_SALDO`]={item}>
                            {{ Number(item.B8_SALDO) }}
                        </template>
                    </v-data-table>
                </v-card-text>
            </v-card>
        </v-dialog>
    </v-container>
</template>

<script>
import Service from "@/services/LogisticaService";

import {
    DxDataGrid,
    DxColumn,
    DxPaging,
    // DxPager,
    DxFilterRow,
    DxRemoteOperations,
    DxColumnChooser,
    DxScrolling,
    DxSummary,
    DxTotalItem,
    DxExport, Dx
} from "devextreme-vue/data-grid";
import CustomStore from "devextreme/data/custom_store";

export default {
    name: "ConsultaEstoque",

    components: {
        DxDataGrid,
        DxColumn,
        DxPaging,
        DxFilterRow,
        DxRemoteOperations,
        DxColumnChooser,
        DxScrolling,
        DxSummary,
        DxTotalItem,
        DxExport
    },
    data() {
        return {
            dataSource: null,
            filterSaldo: false,
            abrirLote: false,
            dialog: false,
            loading: false,
            lotes: [],
            headers: [
                { text: "Lote", align: "left", sortable: true, value: "B8_LOTECTL" },
                { text: "Validade", align: "left", sortable: true, value: "B8_DTVALID" },
                { text: "Saldo", align: "right", sortable: true, value: "B8_SALDO" }
            ],
            produtoSel: ""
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
                    width: 140,
                    text: 'Somente com Saldo',
                    onValueChanged: this.filtrarSaldo.bind(this)
                }
            })
            e.toolbarOptions.items.push({
                location: 'before',
                widget: 'dxCheckBox',
                options: {
                    width: 250,
                    text: 'Abrir por Lote',
                    onValueChanged: this.abrirPorLote.bind(this)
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

        abrirPorLote(e) {
            this.abrirLote = e.value
            this.refreshDataGrid()
        },

        filtrarSaldo(e) {
            this.filterSaldo = e.value 
            this.refreshDataGrid()
        },

        refreshDataGrid() {
            this.$refs['divergenciaGrid'].instance.refresh();
        },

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
                return Service.getEstoquesB2(
                    loadOptions.skip / loadOptions.take + 1,
                    loadOptions.take,
                    JSON.stringify(loadOptions.filter),
                    order,
                    this.filterSaldo,
                    this.abrirLote
                ).then(resp => {
                    return {
                        data: resp.data.dados.data,
                        totalCount: semapaginacao ? resp.data.dados.length : resp.data.dados.total,
                        summary: [resp.data.dados.total, resp.data.dados.saldo]
                    };
                });
            } catch (error) {
                throw new Error("Data Loading Error");
            }
        },

        openDialog(event) {
            this.lotes = []
            this.loading = true
            this.produtoSel = event.data.B2_COD
            this.dialog = true
            Service.getLotes(1, 1000, '[["B8_PRODUTO","=","'+ event.data.B2_COD +'"],["B8_SALDO","<>",0],["B8_FILIAL","=","0101"],["B8_LOCAL","=","'+event.data.B2_LOCAL+'"]]', null).then(resp => {
                this.lotes = resp.data.dados.data
            }).finally(() => {
                this.loading = false
            })
            
        },

        dateFormat(protheusDate) {
            return protheusDate.substring(6, 8) + '/' + protheusDate.substring(4, 6) + '/' + protheusDate.substring(0, 4)
        }
    },
    beforeMount() {
        this.dataSource = new CustomStore({
            key: 'R_E_C_N_O_',
            load: this.loadData
        })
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
