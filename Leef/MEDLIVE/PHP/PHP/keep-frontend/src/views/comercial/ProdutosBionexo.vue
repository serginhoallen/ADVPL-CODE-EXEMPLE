    <template>
    <v-container fluid>
        <dx-data-grid
            ref="grdBionexo"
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
            <dx-remote-operations :sorting="true" :paging="true" :filtering="true" :group-paging="true" />
            <dx-filter-row :visible="true" />
            <dx-column                
                caption="Produto"
                data-field="CODIGO"
                data-type="string"
                :max-width="90"
                :allow-filtering="true"
            /> 
            <dx-column                
                caption="Descrição"
                data-field="PRODUTO"
                data-type="string"
                :allow-filtering="true"
            /> 
            <dx-column                
                caption="Fabricante"
                data-field="FABRICANTE"
                data-type="string"
                :allow-filtering="true"
            />
            <dx-column                
                caption="GTIN"
                data-field="GTIN"
                data-type="string"
                :allow-filtering="true"
            /> 
            <dx-column                
                caption="Registro Anvisa"
                data-field="REG_ANVISA"
                data-type="string"
                :allow-filtering="true"
            /> 
            <dx-column                
                caption="Classe"
                data-field="DESCCLASSE"
                data-type="string"
                :allow-filtering="true"
            /> 
            <dx-paging :page-size="30" />
        </dx-data-grid>
        <v-overlay :value="overlay">
            <v-progress-linear indeterminate size="64" color="red"></v-progress-linear>
            <p class="text--center">Gerando Arquivo...</p>
        </v-overlay>
    </v-container>
</template>

<script>
import Service from "@/services/ProdutoService";
import {
    DxDataGrid,
    DxColumn,
    DxPaging,
    DxFilterRow,
    DxRemoteOperations,
    DxColumnChooser,
    DxScrolling
} from "devextreme-vue/data-grid";
import { DxCheckBox } from 'devextreme-vue/check-box';
import CustomStore from "devextreme/data/custom_store";

export default {
    name: "ProdutosBionexo",
    components: {
        DxDataGrid,
        DxColumn,
        DxPaging,
        DxFilterRow,
        DxRemoteOperations,
        DxColumnChooser,
        DxScrolling
    },
    data() {
        return {
            dataSource: null,
            filtroTipo: null,
            filtroStatus: null,
            overlay: false
        };
    },
    computed: {
        height: function() {
            return window.innerHeight - 100;
        },
        prioridades: function() {
            let prioridades = []
            for (let index = 0; index < 101; index++) {
                prioridades.push(index)
            }
            return prioridades
        }
    },
    methods: {
        onToolbarPreparing(e) {
            e.toolbarOptions.items.push({
                location: 'before',
                widget: 'dxSelectBox',
                options: {
                    width: 200,
                    items: [ 
                        { value: null, text: 'Todos Grupos'}, 
                        { value: 'mat_odonto', text: 'Odonto' }, 
                        { value: 'medicamentos', text: 'Medicamentos' }, 
                        { value: 'mat_med', text: 'Material Médico' },
                        { value: 'mat_limp_descart', text: 'Material Limpeza' },
                        { value: 'dietas_enterais', text: 'Dietas Enterais' },
                    ],
                    displayExpr: 'text',
                    valueExpr: 'value',
                    value: null,
                    onValueChanged: this.filtrar.bind(this)
                }
            })
             e.toolbarOptions.items.push({
                location: 'before',
                widget: 'dxSelectBox',
                options: {
                    width: 200,
                    items: [ 
                        { value: null, text: 'Todos Produtos'}, 
                        { value: 'ativos', text: 'Somente Ativos' }, 
                        { value: 'inativos', text: 'Somente Inativos' }
                    ],
                    displayExpr: 'text',
                    valueExpr: 'value',
                    value: null,
                    onValueChanged: this.filtrarStatus.bind(this)
                }
            })
            e.toolbarOptions.items.push({
                location: 'before',
                widget: 'dxButton',
                options: {
                    text: 'Baixar Tabela',
                    icon: 'download',
                    onClick: this.baixarTabela.bind(this)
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

        refreshDataGrid() {
            this.$refs['grdBionexo'].instance.refresh();
        },

        async baixarTabela() {
            this.overlay = true
            Service.getExcelBionexo(this.filtroTipo, this.filtroStatus).then(resp => {
                var fileURL = window.URL.createObjectURL(new Blob([resp.data]));
                var fileLink = document.createElement('a');
                fileLink.href = fileURL;
                fileLink.target = '_blank'
                fileLink.setAttribute('download', this.filtroTipo + '-protheus.xlsx');
                document.body.appendChild(fileLink);
                fileLink.click();
            }).finally(() => {
                this.overlay = false
            })
        },

        filtrar(e) {
            this.filtroTipo = e.value
            this.refreshDataGrid()
        },

        filtrarStatus(e) {
            this.filtroStatus = e.value
            this.refreshDataGrid()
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
                return Service.getProdutosBionexo(
                    loadOptions.skip / loadOptions.take + 1,
                    loadOptions.take,
                    JSON.stringify(loadOptions.filter),
                    order,
                    this.filtroTipo,
                    this.filtroStatus
                ).then(resp => {
                    return {
                        data: resp.data.dados.data,
                        totalCount: semapaginacao ? resp.data.dados.length : resp.data.dados.total
                    };
                });
            } catch (error) {
                throw new Error("Data Loading Error");
            }
        }
    },
    mounted() {
        this.dataSource = new CustomStore({
            load: this.loadData
        })
    }
}
</script>

<style scoped>
    .dx-datagrid .dx-row > td {
        font-size:11px;        
    } 

    td[role=columnheader] {  
        text-align: center!important ;
        vertical-align: text-top;
    } 
</style>