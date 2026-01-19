
    <template>
    <v-container fluid>
        <dx-data-grid
            :data-source="dataSource"
            :show-borders="true"
            :remote-operations="true"
            :allow-column-resizing="true"
            :allow-column-reordering="true"
            :repaint-changes-only="true"
            :word-wrap-enabled="true"
            :column-auto-width="true"
            :height="height"
        >
            <dx-scrolling column-rendering-mode="virtual" mode="select"/>
            <dx-column-chooser :enabled="true"/>
            <dx-remote-operations :sorting="true" :paging="true" :filtering="true" />
            <dx-header-filter :visible="showFilterRow" />
            <dx-filter-row :visible="true" />
            <dx-column
                data-field="Pedido"
                caption="Pedido"
                data-type="string"
                :allow-header-filtering="false"
                :allow-filtering="true"
            />
            <dx-column
                data-field="Emissao"
                caption="Emissão"
                data-type="date"
                :allow-header-filtering="false"
                :allow-filtering="true"
            />
            <dx-column
                data-field="Cliente"
                caption="Cód Cliente"
                data-type="string"
                :allow-header-filtering="false"
                :allow-filtering="true"
            />
            <dx-column
                data-field="LojaCliente"
                caption="Loja"
                data-type="string"
                :allow-header-filtering="false"
                :allow-filtering="true"
            />
            <dx-column
                data-field="Nomecliente"
                caption="Nome"
                data-type="string"
                :allow-header-filtering="false"
                :allow-filtering="true"
            />
            <dx-column
                data-field="DescricaoSegmento"
                caption="Segmento"
                data-type="string"
                :allow-header-filtering="true"
                :allow-filtering="true"
            />
            <dx-column
                data-field="Tipo"
                caption="Tipo"
                data-type="string"
                :allow-header-filtering="false"
                :allow-filtering="true"
            />
            <dx-column
                data-field="Empenho"
                caption="Empenho"
                data-type="string"
                :allow-header-filtering="false"
                :allow-filtering="true"
            />
            <dx-column
                data-field="Item"
                caption="Item"
                data-type="string"
                :allow-header-filtering="false"
                :allow-filtering="true"
            />
            <dx-column
                data-field="Codproduto"
                caption="Cód Produto"
                data-type="string"
                :allow-header-filtering="false"
                :allow-filtering="true"
            />
            <dx-column
                data-field="Produto"
                caption="Produto"
                data-type="string"
                :allow-header-filtering="false"
                :allow-filtering="true"
            />
            <dx-column
                data-field="UnidadeMedida"
                caption="Unid."
                data-type="string"
                :allow-header-filtering="false"
                :allow-filtering="true"
            />
            <dx-column
                data-field="Quantidade"
                caption="Quantidade"
                data-type="number"
                :allow-header-filtering="false"
                :allow-filtering="true"
            />
            <dx-column
                data-field="ValorUnitario"
                caption="Vlr. Unit."
                data-type="number"
                :allow-header-filtering="false"
                :allow-filtering="true"
                format="currency"
                :precision="2"
            />
            <dx-column
                data-field="ValorTotal"
                caption="Vlr. Total"
                data-type="number"
                format="currency"
                :precision="2"
                :allow-header-filtering="false"
                :allow-filtering="true"
            />
            <dx-paging :page-size="30" />
            <dx-pager :show-page-size-selector="true" :allowed-page-sizes="[8, 30, 50]" />
        </dx-data-grid>
    </v-container>
</template>

<script>
import Service from "@/services/ComprasService";
import {
    DxDataGrid,
    DxColumn,
    DxPaging,
    DxPager,
    DxHeaderFilter,
    DxFilterRow,
    DxRemoteOperations,
    DxColumnChooser,
    DxScrolling
} from "devextreme-vue/data-grid";
import CustomStore from "devextreme/data/custom_store";

const store = new CustomStore({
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
            return Service.getItensColocados(
                loadOptions.skip / loadOptions.take + 1,
                loadOptions.take,
                JSON.stringify(loadOptions.filter),
                order
            ).then(resp => {
                return {
                    data: resp.data.dados.data,
                    totalCount: semapaginacao
                        ? resp.data.dados.length
                        : resp.data.dados.total
                };
            });
        } catch (error) {
            throw new Error("Data Loading Error");
        }
    }
});

export default {
    name: "ItensColocados",
    components: {
        DxDataGrid,
        DxColumn,
        DxPaging,
        DxPager,
        DxHeaderFilter,
        DxFilterRow,
        DxRemoteOperations,
        DxColumnChooser,
        DxScrolling
    },
    data() {
        return {
            dataSource: store,
            showFilterRow: true
        };
    },
    computed: {
        height: function() {
            return window.innerHeight - 100;
        }
    },
};
</script>
