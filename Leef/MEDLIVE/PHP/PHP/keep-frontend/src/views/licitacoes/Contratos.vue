
    <template>
    <v-container fluid>
        <dx-data-grid :data-source="dataSource"
                      :show-borders="true"
                      :remote-operations="true"
                      :allow-column-resizing="true"
                      :allow-column-reordering="false"
                      :repaint-changes-only="true"
                      :word-wrap-enabled="true"
                      :column-auto-width="true"
                      :height="height">
            <!-- Itens do contrato ////-->
            <!-- Itens do contrato //// -->
            <dx-scrolling column-rendering-mode="virtual" mode="select" />
            <dx-column-chooser :enabled="true" />
            <dx-remote-operations :sorting="true" :paging="true" :filtering="true" :group-paging="true" :summary="true" />
            <dx-filter-row :visible="true" />
            <dx-column caption="Contrato"
                       data-field="CN9_NUMERO"
                       data-type="string"
                       :max-width="90"
                       :allow-filtering="true" />
            <dx-column caption="Cliente"
                       data-field="CN9_MNOME"
                       data-type="string"
                       :allow-filtering="true" />
            <dx-column caption="Cidade"
                       data-field="pessoa.cliente.A1_MUN"
                       data-type="string"
                       :allow-filtering="true" />
            <dx-column caption="UF"
                       data-field="pessoa.cliente.A1_EST"
                       data-type="string"
                       :allow-filtering="true" />
            <dx-column caption="Valor Contrato"
                       data-field="CN9_VLINI"
                       :allow-filtering="true"
                       format="currency"
                       :precision="2">
            </dx-column>
            <dx-column caption="Valor Saldo"
                       data-field="CN9_SALDO"
                       data-type="currency"
                       :allow-filtering="true"
                       format="currency"
                       precision="2" />
            <dx-column caption="Data Início"
                       data-field="CN9_DTINIC"
                       data-type="date"
                       :allow-filtering="true" />
            <dx-column caption="Data Fim"
                       data-field="CN9_DTFIM"
                       data-type="date"
                       :allow-filtering="true" />
            <dx-column caption="Situação"
                       data-field="VIGENCIA"
                       data-type="string"
                       :allow-filtering="true"
                       :allow-sorting="false" />
            <dx-column caption="Ações"
                       data-field="R_E_C_N_O_"
                       data-type="number"
                       cell-template="acoes"
                       alignment="center"
                       :allow-filtering="false" />
            <dx-paging :page-size="30" />
            <dx-pager :show-page-size-selector="true" :allowed-page-sizes="[8, 30, 50]" />
            <dx-summary>
                <dx-total-item column="R_E_C_N_O_"
                               summaryType="count"
                               showInColumn="CN9_NUMERO"
                               alignment="left">
                </dx-total-item>
            </dx-summary>
            <template #acoes="{ data }">
                <v-btn icon target="_blank" :to="'/licitacoes/contratos/' + data.data.R_E_C_N_O_">
                    <v-icon color="secondary">mdi-monitor-dashboard</v-icon>
                </v-btn>
            </template>
        </dx-data-grid>
    </v-container>
</template>

<script>
import Service from "@/services/LicitacaoService";
import {
    DxDataGrid,
    DxColumn,
    DxPaging,
    DxPager,
    DxFilterRow,
    DxRemoteOperations,
    DxColumnChooser,
    DxScrolling,
    DxSummary,
    DxTotalItem
} from "devextreme-vue/data-grid";
import CustomStore from "devextreme/data/custom_store";

const store = new CustomStore({
    key: "R_E_C_N_O_",
    load: function(loadOptions) {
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
            return Service.getContratosProtheus(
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
    }
});

export default {
    name: "Contratos",
    components: {
        DxDataGrid,
        DxColumn,
        DxPaging,
        DxPager,
        DxFilterRow,
        DxRemoteOperations,
        DxColumnChooser,
        DxScrolling,
        DxSummary,
        DxTotalItem
    },
    data() {
        return {
            dataSource: store,
            showFilterRow: true,
            visibleRealizado: false
        };
    },
    computed: {
        height: function() {
            return window.innerHeight - 100;
        }
    },   
};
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