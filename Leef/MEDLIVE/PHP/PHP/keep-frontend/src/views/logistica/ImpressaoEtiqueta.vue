    <template>
    <v-container fluid>
        <dx-data-grid
            ref="retornosGrid"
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
            @row-prepared="rowPrepared"  
            @toolbar-preparing="onToolbarPreparing($event)"
        >            
            <dx-scrolling column-rendering-mode="virtual" mode="virtual"/>
            <dx-column-chooser :enabled="true"/>
            <dx-remote-operations :sorting="true" :paging="true" :filtering="true" />
            <dx-filter-row :visible="true" />
            <dx-column                
                caption="Pedido"
                data-field="pedido"
                data-type="string"
                :width="150"
                alignment="center"
                :allow-filtering="true"
                css-class="customCell"
            /> 
            <dx-column                 
                caption="Cliente"
                data-field="cliente"
                data-type="string"
                :max-width="350"
                :allow-filtering="true"
                css-class="customCell"
            /> 
            <dx-column                
                caption="Nota Fiscal"
                data-field="notafiscal"
                data-type="string"
                :max-width="100"
                :allow-filtering="true"
                css-class="customCell"
            /> 
            <dx-column                
                caption="Volumes"
                data-field="volumes_pedido"
                data-type="number"
                :max-width="80"
                alignment="center"
                :allow-filtering="true"
                css-class="customCell"
            /> 
            <dx-column                
                caption="Ações"
                cell-template="acoes"
                alignment="center"
                css-class="customCell"
            /> 
            <dx-paging :page-size="30" />
            <template #acoes="{ data }">
                <div>
                    <v-btn icon x-large @click="imprimir(data.data)" :disabled="!data.data.notafiscal">
                        <v-icon color="blue">mdi-cloud-print</v-icon>   
                    </v-btn>
                </div>
            </template>
        </dx-data-grid>
        <v-snackbar dark :color="toast.color" v-model="toast.visible">{{ toast.mensagem }}</v-snackbar>
    </v-container>
</template>

<script>
import Service from "@/services/LogisticaService";
import {
    DxDataGrid,
    DxColumn,
    DxPaging,
    DxFilterRow,
    DxRemoteOperations,
    DxColumnChooser,
    DxScrolling
} from "devextreme-vue/data-grid";
import CustomStore from "devextreme/data/custom_store";

export default {
    name: "ImpressaoEtiqueta",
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
            filtroImpressos: null,
            filtroFilial: '0101',
            toast: {
                visible: false,
                mensagem: '',
                color: 'success'
            }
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
                location: 'after',
                widget: 'dxButton',
                options: {
                    icon: 'refresh',
                    onClick: this.refreshDataGrid.bind(this)
                }
            })
            e.toolbarOptions.items.push({
                location: 'before',
                widget: 'dxSelectBox',
                options: {
                    width: 200,
                    items: [ { value: '0101', text: 'Medlive Vera Cruz'}, { value: '0105', text: 'Filial São Paulo' } ],
                    displayExpr: 'text',
                    valueExpr: 'value',
                    value: '0101',
                    onValueChanged: this.filtraFilial.bind(this)
                }
            })
            e.toolbarOptions.items.push({
                location: 'before',
                widget: 'dxCheckBox',
                options: {
                    width: 200,
                    text: 'Somente Não Impressos',
                    onValueChanged: this.changeMode.bind(this)
                }
            }) 
        },

        filtraFilial(e) {
            this.filtroFilial = e.value
            this.refreshDataGrid()
        },

        changeMode(event) {
            if (event.value) {
                this.filtroImpressos = true
            } else {
                this.filtroImpressos = null
            }
            this.refreshDataGrid()
        },

        refreshDataGrid() {
            this.$refs['retornosGrid'].instance.refresh();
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
                return Service.getPedidosSpark(
                    loadOptions.skip / loadOptions.take + 1,
                    loadOptions.take,
                    JSON.stringify(loadOptions.filter),
                    order,
                    this.filtroImpressos,
                    true,
                    this.filtroFilial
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

        rowPrepared(event){
            if (event.rowType != 'data') return
            event.rowElement.style.fontWeight = 'bold'
            event.rowElement.style.fontSize = '50px'
        },

        async imprimir(dados) {
            const response = await Service.imprimirEtiqueta(dados)
            if (response.status == 200) {
                this.toast.color = 'success'
                this.toast.mensagem = response.data.mensagem
            } else {
                this.toast.color = 'error'
                this.toast.mensagem = response.data.mensagem
            }
            this.toast.visible = true
            this.refreshDataGrid()
        }

    },
    mounted() {
        this.dataSource = new CustomStore({
            load: this.loadData
        })
    }
}
</script>

<style>
    .customCell {
        font-size: 15px !important;        
    } 

    td[role=columnheader] {  
        text-align: center!important ;
        vertical-align: text-top;
    } 
</style>