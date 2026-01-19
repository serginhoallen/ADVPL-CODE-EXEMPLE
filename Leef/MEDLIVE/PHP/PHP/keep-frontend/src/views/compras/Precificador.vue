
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
            :on-row-prepared="preparaLinha"
        >
            <dx-scrolling column-rendering-mode="virtual" mode="select"/>
            <dx-column-chooser :enabled="true"/>
            <dx-remote-operations :sorting="true" :paging="true" :filtering="true" />
            <dx-editing mode="batch" :allow-updating="true" />
            <dx-header-filter :visible="showFilterRow" />
            <dx-filter-row :visible="true" />
            <dx-column
                data-field="B1_FILIAL"
                caption="Filial"
                data-type="string"
                :allow-header-filtering="true"
                :allow-filtering="true"
                :allow-editing="false"
            />
            <dx-column
                data-field="B1_COD"
                caption="Código"
                data-type="string"
                :allow-header-filtering="true"
                :allow-filtering="true"
                :allow-editing="false"
                cell-template="link-precificador"
            />
            <dx-column
                data-field="B1_DESC"
                caption="Descrição"
                data-type="string"
                :allow-header-filtering="false"
                :allow-filtering="true"
                :min-width="350"
            />
            <dx-column
                data-field="B1_UM"
                caption="Un. Medida"
                data-type="string"
                :allow-header-filtering="false"
                :allow-filtering="false"
                :allow-editing="false"
                :min-width="50"
            />
            <dx-column
                data-field="B1_MFABR"
                caption="Fabricante"
                data-type="string"
                :allow-header-filtering="false"
                :allow-filtering="true"
                :allow-editing="false"
                :min-width="350"
            />
            <dx-column
                data-field="PRECOCOMPRA"
                caption="Ult. Preço Compra"
                data-type="number"
                :calculate-display-value="(e) => { return (new Number(e.PRECOCOMPRA)).toLocaleString() }"
                :allow-header-filtering="false"
                :allow-filtering="false"
                :allow-editing="false"
            />
            <dx-column
                data-field="PRECOVENDA"
                caption="Preço Venda"
                data-type="number"
                :calculate-display-value="(e) => { return (new Number(e.PRECOVENDA)).toLocaleString() }"
                :allow-header-filtering="false"
                :allow-filtering="false"
                :allow-editing="false"
            />
            <dx-column
                data-field="VALPF175"
                caption="Valor PF 17,5"
                data-type="number"
                :calculate-display-value="(e) => { return (new Number(e.VALPF175)).toLocaleString() }"
                :allow-header-filtering="false"
                :allow-filtering="false"
                :allow-editing="false"
            />
            <dx-column
                data-field="MARGEMCONTRIB"
                caption="Margem Contrib."
                data-type="number"
                :calculate-display-value="(e) => { return (new Number(e.MARGEMCONTRIB)).toLocaleString() }"
                :allow-header-filtering="false"
                :allow-filtering="true"
                :allow-editing="false"
            />
            <dx-column
                data-field="B1_MPRCMIN"
                caption="Preço Mínimo"
                data-type="number"
                :allow-header-filtering="false"
                :allow-editing="true"
                :allow-filtering="false"
            />
            <dx-column
                data-field="B1_MPCUSOP"
                caption="Custo Oper"
                data-type="number"
                :allow-header-filtering="false"
                :allow-editing="true"
                :allow-filtering="false"
            />
            <dx-column
                data-field="B1_MCUSOP2"
                caption="Custo Oper 2"
                data-type="number"
                :allow-header-filtering="false"
                :allow-editing="true"
                :allow-filtering="false"
            />
            <!-- <dx-column
                data-field="B1_MREGANV"
                caption="Libera PF"
                data-type="boolean"
                :allow-header-filtering="false"
                :allow-editing="true"
                :allow-filtering="false"
            /> -->
            <dx-paging :page-size="30" />
            <dx-pager :show-page-size-selector="true" :allowed-page-sizes="[8, 30, 50]" />
            <template #link-precificador="{ data }">
                <a target="_blank" :href="'http://consultas.medlive.local/precificador/lista.php?busca=' + data.text">{{ data.text }}</a>
            </template>
        </dx-data-grid>
    </v-container>
</template>

<script>
import Service from "@/services/ProdutoService";
import {
    DxDataGrid,
    DxColumn,
    DxPaging,
    DxPager,
    DxHeaderFilter,
    DxFilterRow,
    DxRemoteOperations,
    DxEditing,
    DxColumnChooser,
    DxScrolling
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
            return Service.getPrecificador(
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
    },
    update: function(objeto, changes) {
        return Service.updateProduto(objeto, changes);
    }
});

export default {
    name: "ProdutosDatagrid",
    components: {
        DxDataGrid,
        DxColumn,
        DxPaging,
        DxPager,
        DxHeaderFilter,
        DxFilterRow,
        DxRemoteOperations,
        DxEditing,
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
    methods: {
        preparaLinha(e) {
            if (e.rowType == 'data') {
                if (e.data.VALPF175 < e.data.PRECOVENDA && e.data.VALPF175 > 0) {                    
                    e.rowElement.style.color = 'red'
                    e.rowElement.style.fontWeight = 'bold'
                }
            }
        }
    }
};
</script>

<style>
    .dx-datagrid .dx-row > td {
        font-size:10px;
    }
</style>