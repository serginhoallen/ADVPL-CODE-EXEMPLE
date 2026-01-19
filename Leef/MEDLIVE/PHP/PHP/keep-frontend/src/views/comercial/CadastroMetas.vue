
    <template>    
        <v-container fluid>                     
            <dx-data-grid
                ref="datagrid"
                :data-source="dataSource"
                :show-borders="true"
                :remote-operations="true"
                :allow-column-resizing="true"
                :repaint-changes-only="true"
                :word-wrap-enabled="true"
                :column-auto-width="true"
                :row-alternation-enabled="true"
            >
                <dx-scrolling column-rendering-mode="virtual" mode="select"/>
                <dx-remote-operations :sorting="true" :paging="true" :filtering="true" />
                <dx-editing mode="batch" :allow-updating="true" />
                <dx-filter-row :visible="true" />
                <dx-paging :page-size="30" />
                <dx-pager :show-page-size-selector="true" :allowed-page-sizes="[8, 30, 50]" />
                <dx-column
                    v-for="(coluna) in colunas"
                    :key="coluna.dataField"
                    :data-field="coluna.dataField"
                    :caption="coluna.caption"
                    :data-type="coluna.dataType"
                    :allow-filtering="coluna.allowFilter"
                    :allow-editing="coluna.allowEdit"
                    :format="coluna.format"
                    :allow-sorting="false">
                    <dx-column 
                        v-for="(subcoluna, iy) in coluna.sub"
                        :key="iy"
                        :data-field="subcoluna.dataField"
                        :caption="subcoluna.caption"
                        :data-type="subcoluna.dataType"
                        :allow-filtering="subcoluna.allowFilter"
                        :allow-editing="subcoluna.allowEdit"
                        :allow-sorting="false"
                        format="currency"
                    />
                </dx-column>
            </dx-data-grid>
        </v-container>
</template>

<script>
import Service from '@/services/CRMService'
import {
    DxDataGrid,
    DxColumn,
    DxPaging,
    DxPager,
    DxFilterRow,
    DxEditing,
    DxRemoteOperations,
    DxScrolling
} from "devextreme-vue/data-grid";

import CustomStore from "devextreme/data/custom_store";
import moment from 'moment';

export default {
    name: 'CadastroMetas',

    components: {
        DxDataGrid,
        DxColumn,
        DxPaging,
        DxPager,
        DxFilterRow,
        DxEditing,
        DxRemoteOperations,
        DxScrolling
    },

    props: {
        tipo: { default: 'I', type: String }
    },

    data() {
        return {   
            dataSource: null,
            colunasOk: false,
            colunasPeriodo: [],
            colunas: [
                { dataField: 'codigo_protheus', caption: 'Código', dataType: 'string', allowFilter: true, allowEdit: false },
                { dataField: 'vendedor.A3_NOME', caption: 'Nome', dataType: 'string', allowFilter: true, allowEdit: false },
                { dataField: 'nucleo.nome', caption: 'Núcleo', dataType: 'string', allowFilter: true, allowEdit: false },
                { dataField: 'meta', caption: 'Meta Mês Atual', dataType: 'number', allowFilter: true, allowEdit: true, format: 'currency' }
            ]
        }
    },

    beforeMount() {
        this.dataSource = new CustomStore({
            key: "idvendedor_meta",
            load: this.loadData,
            update: this.update
        });
    },

    mounted() {
        let colunaHist = { caption: 'Histórico', sub: [] }
        const data = moment().subtract(1, 'year')
        for (let index = 0; index < 12; index++) {
            colunaHist.sub.push({ 
                dataField: 'historico.'+index+'.valor', 
                caption: data.format('MM/YYYY'), 
                dataType: 'currency', 
                allowFilter: false, 
                allowEdit: false 
            })
            data.add(1, 'month')
        }
        this.colunas.push(colunaHist)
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
                return Service.getVendedoresMetas(
                    loadOptions.skip / loadOptions.take + 1,
                    loadOptions.take,
                    JSON.stringify(loadOptions.filter),
                    order,
                    this.tipo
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

        update(objeto, changes) {        
            return Service.atualizaMeta(objeto, changes);
        }
    }
}
</script>