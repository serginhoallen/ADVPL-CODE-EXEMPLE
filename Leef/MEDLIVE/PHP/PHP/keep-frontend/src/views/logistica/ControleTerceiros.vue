<template>
    <v-container fluid>                                           
        <dx-data-grid           
            ref="grid"
            :data-source="dataSource"
            :show-borders="true"                
            :allow-column-resizing="true"
            :allow-column-reordering="true"
            :repaint-changes-only="true"
            :rowAlternationEnabled="true"
            :word-wrap-enabled="false"
            :column-auto-width="true" 
            :remote-operations="true" 
            height="85vh"                  
            @toolbar-preparing="onToolbarPreparing($event)"             
        >   
            <dx-scrolling column-rendering-mode="virtual" mode="virtual"/>              
            <dx-remote-operations :sorting="true" :paging="true" :grouping="true" :filtering="true" :summary="true"/>      
            <dx-grouping></dx-grouping>          
            <dx-filter-row :visible="true" />              
            <dx-export :enabled="true" />                      
            <dx-column
                data-field="OPERACAO"
                caption="Operação"
                data-type="string" 
                :width="80"
            />
            <dx-column
                data-field="DATA"
                caption="Data"
                data-type="date"
                :allow-filtering="true"
            />
            <dx-column
                data-field="DOCUMENTO"
                caption="Doc"
                data-type="string"
                :allow-filtering="true"
            />
            <dx-column
                data-field="CODIGO_CLIENTE"
                caption="Cod Cliente"
                :allow-filtering="true"                       
            />
            <dx-column
                data-field="LOJA"
                caption="Loja"                                
                data-type="string"
                :allow-filtering="true"                 
            />
            <dx-column
                data-field="NOME_CLIENTE"
                caption="Nome"
                data-type="string"
                :allow-filtering="true"
            />
            <dx-column
                data-field="PRODUTO"
                caption="Produto"
                data-type="string"
                :allow-filtering="true"
            />
            <dx-column
                data-field="FABRICANTE"
                caption="Fabricante"
                data-type="string"
                :allow-filtering="true"
            />
            <dx-column                
                data-field="NOTA"
                caption="Nota"                
                :allow-filtering="true"
            />
            <dx-column                
                data-field="LOTE"
                caption="Lote"                
                :allow-filtering="true"
            />
            <dx-column                
                data-field="ARMAZEM"
                caption="Armazém"                
                :allow-filtering="true"
            />
            <dx-column                
                data-field="TES"
                caption="Tes"  
                :allow-header-filtering="true"              
                :allow-filtering="true"
            />
            <dx-column                
                data-field="TIPO_OPERACAO"
                caption="Tipo Operação"                
                :allow-filtering="true"
            />
            <dx-summary>
                <dx-total-item
                    column="countEntradas"                    
                    showInColumn="OPERACAO"
                    :customizeText="(e)=>{return 'Entradas: ' + e.value}" 
                    alignment="left">   
                </dx-total-item>                                           
                <dx-total-item
                    column="countSaidas"                    
                    showInColumn="OPERACAO"
                    :customizeText="(e)=>{return 'Saídas: ' + e.value}"                    
                    alignment="left">   
                </dx-total-item>                                           
            </dx-summary>
            <dx-paging :page-size="30" />                      
        </dx-data-grid>     
        <v-dialog v-model="popup" max-width="500px">
            <v-card>
                <v-card-text>
                    <v-row>
                        <v-col cols="6">
                            <v-row justify="center">SAÍDAS</v-row>
                            <v-row>522 - Comodato</v-row>
                            <v-row>594 - Saídas / Emprestimos</v-row>
                            <v-row>706 - Visita Tecnica</v-row>
                        </v-col>
                         <v-col cols="6">
                            <v-row justify="center">ENTRADAS</v-row>
                            <v-row>027 - Retorno Comodato</v-row>
                            <v-row>028 - Retorno de Emprestimo</v-row>                            
                            <v-row>233 - Devol  Bonificação</v-row>
                            <v-row>309 - Retorno de Demonstração</v-row>
                            <v-row>310 - Retorno de Emprestimo</v-row>
                        </v-col>
                    </v-row>
                </v-card-text>
            </v-card>                      
        </v-dialog>       
    </v-container>
</template>

<script>
import Service from "@/services/LogisticaService";
import CustomStore from "devextreme/data/custom_store";
import DxTagBox from "devextreme/ui/tag_box"
import {
    DxDataGrid,
    DxColumn,
    DxPaging,
    //DxHeaderFilter,
    DxFilterRow,
    DxRemoteOperations,
    DxColumnChooser,
    DxGrouping,
    DxScrolling,
    DxSummary,
    DxTotalItem,
    DxExport
} from "devextreme-vue/data-grid";

export default {
    name: 'ControleTerceiros',
    components: {
        DxDataGrid,
        DxColumn,
        DxPaging,
        //DxHeaderFilter,
        DxFilterRow,
        DxRemoteOperations,  
        DxGrouping,      
        DxScrolling,
        DxSummary,
        DxTotalItem,
        DxExport
   },
   data() {
        return {            
            dataSource: null,
            showFilterRow: true,   
            popup: false,
            filtroTes: []                      
        };
    },    
    mounted(){
        this.dataSource = new CustomStore({
            load: this.loadData,            
        })
    },
    methods: {
        onToolbarPreparing(e) {    
            e.toolbarOptions.items.push({
                location: 'before',
                widget: 'dxButton',
                options: {
                    icon: 'help',                    
                    text: 'Legenda',
                    onClick: this.showPopup.bind(this)
                }
            })       
            e.toolbarOptions.items.push({
                location: 'after',
                widget: 'dxButton',
                options: {
                    icon: 'refresh',
                    onClick: this.refreshDataGrid.bind(this)
                }
            }),           
            e.toolbarOptions.items.push({
                location: 'before',
                widget: 'dxTagBox',
                options: {
                    width:250,
                    height:35,
                    onValueChanged: this.filtraTes.bind(this),
                    displayExpr: "text",
                    valueExpr: "value",                    
                    showSelectionControls: true,
                    hint: "Filtrar TES",
                    maxDisplayedTags:4,
                    multiline:false,
                    items:[
                        {value: '522', text:"522"},
                        {value: '594', text:"594"},
                        {value: '706', text:"706"},
                        {value: '027', text:"027"},
                        {value: '028', text:"028"},
                        {value: '233', text:"233"},
                        {value: '309', text:"309"},
                        {value: '310', text:"310"},                        
                    ],
                    placeholder: "Filtrar TES",
                    text:"Filtrar TES"
                }
            })
        },
        filtraTes(e){
            this.filtroTes = e.value
            this.$refs['grid'].instance.refresh();
        },
        showPopup(){
            this.popup = true
        },
        refreshDataGrid() {
            this.$refs['grid'].instance.refresh();
        },
        loadData(loadOptions) {
            let order;
            let semapaginacao = loadOptions.dataField !== undefined || loadOptions.isLoadingAll;
            if (loadOptions.sort) {
                order = loadOptions.sort[0].selector;
                if (loadOptions.sort[0].desc) {
                    order += "|desc";
                }
            }              
            if(!loadOptions.filter){
                loadOptions.filter = []
            }
            if(this.filtroTes.length > 0){
                loadOptions.filter.push("and")
                loadOptions.filter.push(["TES", "in", this.filtroTes.join(",")])                
            }            
            try {
                return Service.getControleTerceiros(
                    loadOptions.skip / loadOptions.take + 1,
                    loadOptions.take,
                    JSON.stringify(loadOptions.filter),
                    order
                ).then(resp => {
                    return {
                        data: resp.data.dados.data,
                        totalCount: semapaginacao ? resp.data.dados.length : resp.data.dados.total,
                        summary: [resp.data.dados.total, resp.data.dados.countEntradas, resp.data.dados.countSaidas]
                    };
                });
            } catch (error) {
                throw new Error("Data Loading Error");
            }
        }       
    }
}
</script>

<style>
    .dx-icon{
        margin-top:-7px;
    }
    .dx-tagbox:not(.dx-texteditor-empty):not(.dx-editor-filled):not(.dx-editor-outlined):after {  
        border-bottom: 1px solid;
        border-color: grey;
    }

    .dx-tagbox:not(.dx-texteditor-empty):not(.dx-editor-filled):not(.dx-editor-outlined).dx-state-hover:after{
        border-bottom: 1px solid;
        border-color: grey;
    }

    .dx-tagbox:not(.dx-texteditor-empty):not(.dx-editor-filled):not(.dx-editor-outlined).dx-state-focused:after{
        border-bottom: 1px solid;
        border-color: grey;
    }
</style>