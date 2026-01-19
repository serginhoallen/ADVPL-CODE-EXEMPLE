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
                data-field="PEDIDO"
                caption="Nº Pedido"
                data-type="string"   
                cell-template="pedido"  
                :allow-filtering="true"            
            />
            <dx-column
                data-field="NOTAFISCAL"
                caption="NF"
                data-type="string"   
                cell-template="nf"  
                :allow-filtering="true"            
            />
            <dx-column
                data-field="CODCLIENTE"
                cell-template="codcliente"
                caption="Cod Loja"
                data-type="string"
                :allow-filtering="true"
            />
            <dx-column
                data-field="CLIENTE"
                caption="Cliente"
                data-type="string"
                :allow-filtering="true"
            />
             <dx-column
                data-field="VENDEDOR"
                caption="Vendedor"
                data-type="string"
                :allow-filtering="true"
            />
            <dx-column
                data-field="SEGMENTO"
                caption="Segmento"
                :allow-filtering="true"                       
            />
            <dx-column
                data-field="PRODUTO"
                caption="Produto"                                
                data-type="string"
                :allow-filtering="true"                 
            />
            <dx-column
                data-field="EMISSAO"
                caption="Emissão"
                data-type="date"
                :allow-filtering="true"
            />
            <dx-column
                data-field="VLRUNIT"
                caption="Valor Unitário"
                data-type="number"
                :format="{type:'currency', currency:'BRL', precision:2}"
                :allow-filtering="true"
            />
            <dx-column
                data-field="QTD_PEDIDO"
                caption="Qtd Pedido"    
                data-type="number"            
                :allow-filtering="true"
            />
            <dx-column
                data-field="QTD_FATURADA"
                data-type="number"            
                caption="Qtd Faturada"                
                :allow-filtering="true"
            />
            <dx-column
                data-field="QTD_CANCELADA"
                data-type="number"            
                caption="Qtd Cancelada"                
                :allow-filtering="true"
            />
            <dx-column
                data-field="QTD_COLETADA"
                data-type="number"            
                caption="Qtd Coletada"                
                :allow-filtering="true"
            />      
            <dx-column
                data-field="SALDO"
                data-type="number"            
                caption="Saldo"                
                :allow-filtering="true"
            />
            <dx-column
                data-field="VLRSALDO"
                data-type="number"
                :format="{type:'currency', currency:'BRL', precision:2}"       
                caption="Valor Saldo"                
                :allow-filtering="true"
            />     
            <dx-summary>
                <dx-total-item
                    column="REGISTROS"                    
                    showInColumn="PEDIDO"
                    :customizeText="(e)=>{return 'Nº Registros: ' + e.value}"                    
                    alignment="left">   
                </dx-total-item>   
                <dx-total-item
                    column="TOTALVLRSALDO"                    
                    showInColumn="VLRSALDO"
                    :customizeText="(e)=>{return 'Total: R$ ' + new Number(e.value).toLocaleString()}"                    
                    alignment="left">   
                </dx-total-item>       
                <dx-total-item
                    column="TOTALSALDO"                    
                    showInColumn="SALDO"
                    :customizeText="(e)=>{return 'Saldo: ' + new Number(e.value).toLocaleString()}" 
                    alignment="left">   
                </dx-total-item>                                                                                                             
            </dx-summary>
            <template #codcliente="{ data }">
                <a target="_blank" :href="'http://consultas.medlive.local/pesquisacliente/consulta.php?id=' + data.data.R_E_C_N_O_">{{ data.text + "-" + data.data.LOJA}}</a>
            </template>
            <template #pedido="{ data }">
                <a target="_blank" :href="'http://consultas.medlive.local/pedidos/pedido.php?cod=' + data.data.PEDIDO">{{ data.text }}</a>
            </template>
            <template #nf="{ data }">
                <a target="_blank" :href="'http://consultas.medlive.local/consultanf/processa.php?nota='+ data.data.NOTAFISCAL + '&serie=1&tipo=Saida'">{{ data.text }}</a>
            </template>
            <dx-paging :page-size="30" />                      
        </dx-data-grid>            
    </v-container>
</template>

<script>
import Service from "@/services/LogisticaService";
import CustomStore from "devextreme/data/custom_store";
import {
    DxDataGrid,
    DxColumn,
    DxPaging,
    DxFilterRow,
    DxRemoteOperations,
    DxColumnChooser,
    DxGrouping,
    DxScrolling,
    DxExport,
    DxSummary,
    DxTotalItem,
} from "devextreme-vue/data-grid";

export default {
    name: 'FaturamentoDivergente',
    components: {
        DxDataGrid,
        DxColumn,
        DxPaging,        
        DxFilterRow,
        DxRemoteOperations,  
        DxGrouping,      
        DxScrolling,
        DxExport,
        DxSummary,
        DxTotalItem,
   },
   data() {
        return {            
            dataSource: null,
            showFilterRow: true,          
            filtraC: false,                                
            filtraF: false,                                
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
                location: 'after',
                widget: 'dxButton',
                options: {
                    icon: 'refresh',
                    onClick: this.refreshDataGrid.bind(this)
                }
            })        
            e.toolbarOptions.items.push({
                location: 'before',
                widget: 'dxCheckBox',
                options: {
                    width: 200,
                    text: 'Faturada Maior',
                    onValueChanged: this.filtraFatColet.bind(this)
                }
            })     
            e.toolbarOptions.items.push({
                location: 'before',
                widget: 'dxCheckBox',
                options: {
                    width: 200,
                    text: 'Faturada Menor',
                    onValueChanged: this.filtraColetFat.bind(this)
                }
            })     
        },        
        filtraColetFat(e) {            
            this.filtraC = e.value
            this.$refs['grid'].instance.refresh();
        },   
        filtraFatColet(e) {            
            this.filtraF = e.value
            this.$refs['grid'].instance.refresh();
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
            try {
                return Service.getFaturamentoDivergente(
                    loadOptions.skip / loadOptions.take + 1,
                    loadOptions.take,
                    JSON.stringify(loadOptions.filter),
                    order,
                    this.filtraF,
                    this.filtraC
                ).then(resp => {
                    return {
                        data: resp.data.dados.data,
                        totalCount: semapaginacao ? resp.data.dados.length : resp.data.dados.total,
                        summary: [resp.data.dados.REGISTROS, resp.data.dados.TOTALVLRSALDO, resp.data.dados.TOTALSALDO]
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
</style>