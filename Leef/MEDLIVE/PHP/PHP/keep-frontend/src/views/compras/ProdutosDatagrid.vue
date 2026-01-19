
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
            <dx-editing mode="batch" :allow-updating="true" />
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
                data-field="B1_MFABR"
                caption="Fabricante"
                data-type="string"
                :allow-header-filtering="false"
                :allow-filtering="true"
                :allow-editing="false"
                :min-width="350"
            />
            <dx-column
                data-field="B1_POSIPI"
                caption="NCM"
                data-type="string"
                :allow-header-filtering="false"
                :allow-filtering="true"
                :allow-editing="true"
                :min-width="150"
            />
            <dx-column
                data-field="B1_GRTRIB"
                caption="Grupo Trib."
                data-type="string"
                :allow-header-filtering="false"
                :allow-filtering="true"
                :allow-editing="true"
                :min-width="250"
            >
                <dx-lookup
                    :data-source="gruposTrib"
                    value-expr="X5_CHAVE"
                    display-expr="X5_DESCRI"
                />
            </dx-column>
            <dx-column
                data-field="B1_CEST"
                caption="CEST"
                data-type="string"
                :allow-header-filtering="false"
                :allow-filtering="true"
                :allow-editing="true"
                :min-width="250"
            >
                <dx-lookup
                    :data-source="codCests"
                    value-expr="F0G_CEST"
                    display-expr="F0G_DESCRI"
                />
            </dx-column>
            <dx-column
                data-field="B1_MSBLQL"
                caption="Status"
                data-type="string"
                :allow-header-filtering="true"
                :allow-filtering="true"
            >
                <dx-lookup
                    :data-source="[{id: 1, desc: 'Sim'},{id: 2, desc: 'Não'}]"
                    value-expr="id"
                    display-expr="desc"
                />
            </dx-column>
            <dx-column
                data-field="B1_CODGTIN"
                caption="GTIN"
                data-type="string"
                :allow-header-filtering="false"
                :allow-filtering="true"
                :min-width="150"
            />
            <dx-column
                data-field="B1_CODBAR"
                caption="Cód Barras"
                data-type="string"
                :allow-header-filtering="false"
                :allow-filtering="true"
                :min-width="150"
            />
            <dx-column
                data-field="B1_UM"
                caption="Unid. Venda"
                data-type="string"
                :allow-header-filtering="true"
                :allow-filtering="true"
                :allow-editing="false"
            />
            <dx-column
                data-field="B1_CONV"
                caption="Míni Venda"
                data-type="number"
                :allow-header-filtering="false"
                :allow-filtering="true"
            />
            <dx-column
                data-field="B1_EDICONV"
                caption="Qtd CMED"
                data-type="number"
                :allow-header-filtering="false"
                :allow-filtering="true"
            />
            <dx-column
                data-field="B1_MBASE"
                caption="Base Reduziza"
                data-type="number"
                :allow-header-filtering="true"
                :allow-filtering="true"
                :allow-editing="true"
            />
            <dx-column
                data-field="B1_VERFIS"
                caption="Verif. Fiscal"
                data-type="string"
                :allow-header-filtering="true"
                :allow-filtering="true"
                :allow-editing="true"
                :min-width="150"
            >
                <dx-lookup
                    :data-source="[{id: 'S', desc: 'Sim'},{id: 'N', desc: 'Não'}]"
                    value-expr="id"
                    display-expr="desc"
                />
            </dx-column>
            <dx-column
                data-field="B1_VERFAR"
                caption="Verif. Farmac."
                data-type="string"
                :allow-header-filtering="true"
                :allow-filtering="true"
                :allow-editing="true"
                :min-width="150"
            >
                <dx-lookup
                    :data-source="[{id: 'S', desc: 'Sim'},{id: 'N', desc: 'Não'}]"
                    value-expr="id"
                    display-expr="desc"
                />
            </dx-column>
            <dx-column
                data-field="B1_REGMS"
                caption="Reg. MS"
                data-type="string"
                :allow-header-filtering="true"
                :allow-filtering="true"
                :allow-editing="true"
            />
            <dx-column
                data-field="B1_MVALIDA"
                caption="Validade MS"
                data-type="string"
                :allow-header-filtering="true"
                :allow-filtering="true"
                :allow-editing="true"
            />
            <dx-column
                data-field="B1_MPORT"
                caption="Portaria"
                data-type="string"
                :allow-header-filtering="true"
                :allow-filtering="true"
                :allow-editing="true"
            />
            <dx-column
                data-field="B1_MCONTRO"
                caption="Controlado"
                data-type="string"
                :allow-header-filtering="true"
                :allow-filtering="true"
                :allow-editing="true"
            >
                <dx-lookup
                    :data-source="[{id: 1, desc: 'Sim'},{id: 2, desc: 'Não'}]"
                    value-expr="id"
                    display-expr="desc"
                />
            </dx-column>
            <dx-column
                data-field="VALPF18"
                caption="PF 18% (R$)"
                data-type="number"
                :allow-header-filtering="false"
                :allow-filtering="true"
                :allow-editing="false"
            />
            <dx-column
                data-field="F2Q_CODANV"
                caption="Registro Anvisa"
                data-type="string"
                :allow-header-filtering="false"
                :allow-filtering="false"
                :allow-editing="true"
                :min-width="150"
            />
            <dx-column
                data-field="F2Q_MOTISE"
                caption="Motivo Isenção"
                data-type="string"
                :allow-header-filtering="false"
                :allow-filtering="false"
                :allow-editing="true"
                :min-width="150"
            />
            <dx-column
                data-field="F2Q_REFANV"
                caption="Ref. Anvisa"
                data-type="string"
                :allow-header-filtering="false"
                :allow-filtering="false"
                :min-width="150"
            >
                <dx-lookup
                    :data-source="[{id: 0, desc: 'Preço Tabelado'},{id: 1, desc: 'Valor agregado'},{id: 2, desc: 'Lista negativa'},{id: 3, desc: 'Lista positiva'},{id: 4, desc: 'Lista neutra'}]"
                    value-expr="id"
                    display-expr="desc"
                />
            </dx-column>
            <dx-column
                data-field="F2Q_PMXANV"
                caption="PMC 17,5"
                data-type="number"
                :allow-header-filtering="false"
                :allow-filtering="false"
                :allow-editing="true"
                :min-width="150"
            />
            <dx-column
                data-field="F2Q_TIPANV"
                caption="Tipo Medic."
                data-type="string"
                :allow-header-filtering="false"
                :allow-filtering="false"
                :allow-editing="true"
                :min-width="150"
            >
                <dx-lookup
                    :data-source="[{id: 0, desc: 'Similar'},{id: 1, desc: 'Genérico'},{id: 2, desc: 'Etico ou de Marca'}]"
                    value-expr="id"
                    display-expr="desc"
                />
            </dx-column>
            <dx-paging :page-size="30" />
            <dx-pager :show-page-size-selector="true" :allowed-page-sizes="[8, 30, 50]" />
        </dx-data-grid>
    </v-container>
</template>

<script>
import Service from "@/services/ProdutoService";
import Helpers from '@/services/HelpersService';
import {
    DxDataGrid,
    DxColumn,
    DxPaging,
    DxPager,
    DxHeaderFilter,
    DxFilterRow,
    DxEditing,
    DxRemoteOperations,
    DxLookup,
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
            return Service.getDados(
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
        DxEditing,
        DxRemoteOperations,
        DxLookup,
        DxColumnChooser,
        DxScrolling
    },
    data() {
        return {
            dataSource: store,
            showFilterRow: true,
            gruposTrib: [],
            codCests: []
        };
    },
    computed: {
        height: function() {
            return window.innerHeight - 100;
        }
    },

    created() {
        Helpers.comboProdGrupoTrib().then(resp => {
            this.gruposTrib = resp.data.dados
        })
        Helpers.comboCEST().then(resp => {
            this.codCests = resp.data.dados
        })
    }
};
</script>