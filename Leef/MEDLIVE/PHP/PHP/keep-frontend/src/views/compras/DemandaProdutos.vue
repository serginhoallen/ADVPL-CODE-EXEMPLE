
    <template>
    <v-container fluid>
        <div class="grid">
            <div 
                style="
                color:black;
                font-size:15px;
                position:absolute;
                z-index:5;
                bottom:46px;
                right:325px
                "
                id="totalCount">
            </div>
            <dx-data-grid
                :data-source="dataSource"
                :show-borders="true"                
                :allow-column-resizing="true"
                :allow-column-reordering="true"
                :repaint-changes-only="true"
                :word-wrap-enabled="true"
                :column-auto-width="true"
                :height="height"   
                :remote-operations="true"                             
            >   
                <dx-export :enabled="true"></dx-export>
                <dx-scrolling column-rendering-mode="virtual" mode="select"/>
                <dx-column-chooser :enabled="true"/>                
                <dx-header-filter :visible="showFilterRow" />
                <dx-remote-operations :sorting="true" :paging="true" :filtering="true" />                
                <dx-filter-row :visible="true" />                        
                <dx-column
                    data-field="produto.codigo"
                    caption="Codigo"
                    data-type="string"
                    :fixed="true" 
                    fixed-position="left"
                    :allow-header-filtering="true"
                    :allow-filtering="true"  ,
                    alignment="center"               
                />
                <dx-column
                    data-field="produto.descricao"
                    caption="Descrição"
                    :min-width="300" 
                    :fixed="true" fixed-position="left"
                    data-type="string"
                    :allow-header-filtering="true"
                    :allow-filtering="true" 
                    alignment="left"               
                />
                <dx-column
                    data-field="produto.fabricante.nome"
                    caption="Fabricante"
                    :min-width="550"                     
                    data-type="string"
                    :allow-header-filtering="true"
                    :allow-filtering="true" 
                    alignment="left"               
                />
                 <dx-column
                    data-field="produto.fabricante.codigo"
                    caption="Cod Fabricante"                                
                    data-type="string"
                    :allow-header-filtering="true"
                    :allow-filtering="true" 
                    alignment="center"               
                    :visible="false"
                />
                <dx-column
                    data-field="pos_ipi"
                    caption="NCM"
                    data-type="number"
                    :allow-header-filtering="true"
                    :allow-filtering="true"  
                    alignment="center"               
                    :visible="false"
                />
                <dx-column
                    data-field="mes1"
                    caption="Janeiro"
                    data-type="number"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    alignment="center"
                    :visible="false"
                />
                <dx-column
                    data-field="mes2"
                    caption="Fevereiro"
                    data-type="number"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    alignment="center"
                    :visible="false"
                />
                <dx-column
                    data-field="mes3"
                    caption="Março"
                    data-type="number"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    alignment="center"
                    :visible="false"
                />
                <dx-column
                    data-field="mes4"
                    caption="Abril"
                    data-type="number"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    alignment="center"
                    :visible="false"
                />
                <dx-column
                    data-field="mes5"
                    caption="Maio"
                    data-type="number"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    alignment="center"
                    :visible="false"
                />
                <dx-column
                    data-field="mes6"
                    caption="Junho"
                    data-type="number"
                    :visible="false"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    alignment="center"
                />
                <dx-column
                    data-field="mes7"
                    caption="Julho"
                    data-type="number"
                    :visible="false"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    alignment="center"
                />
                <dx-column
                    data-field="mes8"
                    caption="Agosto"
                    data-type="number"
                    :visible="false"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    alignment="center"
                />
                <dx-column
                    data-field="mes9"
                    caption="Setembro"
                    data-type="number"
                    :visible="false"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    alignment="center"
                />
                <dx-column
                    data-field="mes10"
                    caption="Outubro"
                    data-type="number"
                    :visible="false"
                    :allow-header-filtering="true"
                    :allow-filtering="true" 
                    alignment="center"                   
                /> 
                <dx-column
                    data-field="mes11"
                    caption="Novembro"
                    data-type="number"
                    :visible="false"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    alignment="center"
                />
                <dx-column
                    data-field="mes12"
                    caption="Dezembro"
                    data-type="number"
                    :visible="false"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    alignment="center"
                />                            
                <dx-column
                    data-field="qtd_pedido_venda"
                    caption="Qtd de Venda"
                    data-type="number"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    alignment="center"
                    :visible="false"
                />
                <dx-column
                    data-field="valor"
                    caption="Valor (R$)"
                    data-type="number"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    alignment="center"
                    :visible="false"
                />
                <dx-column
                    data-field="valor_disponivel"
                    caption="Valor Disponível"
                    data-type="number"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    alignment="center"
                />                
                <dx-column
                    data-field="saldo"
                    caption="Saldo"
                    data-type="number"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    alignment="center"
                />
                <dx-column
                    data-field="saldo_disponivel"
                    caption="Saldo Disponível"
                    data-type="number"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    alignment="center"
                />
                <dx-column
                    data-field="quantidade_compra"
                    caption="Qtd Compra"
                    data-type="number"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    alignment="center"
                />
                <dx-column
                    data-field="ult_compra"
                    caption="Últ Compra"
                    data-type="number"
                    :allow-header-filtering="true"
                    :allow-filtering="true"                    
                    alignment="center"
                />
                <dx-column
                    data-field="vlr_ult_compra"
                    caption="Vlr Últ Compra"
                    data-type="number"
                    :allow-header-filtering="true"
                    :allow-filtering="true"                    
                    alignment="center"
                />
                <dx-column
                    data-field="qtd_enderecar"
                    caption="Qtd Endereçar"
                    data-type="number"
                    :allow-header-filtering="true"
                    :allow-filtering="true"                    
                    alignment="center"
                    :visible="false"
                />
                <dx-column
                    data-field="qtd_entrada_prev"
                    caption="Qtd Entrada Prevista"
                    data-type="number"
                    :allow-header-filtering="true"
                    :allow-filtering="true"                    
                    alignment="center"
                />
                <dx-column
                    data-field="qtd_reserva"
                    caption="Qtd Reserva"
                    data-type="number"
                    :allow-header-filtering="true"
                    :allow-filtering="true"                    
                    alignment="center"
                    :visible="false"
                />      
                <dx-column
                    data-field="regressao_15"
                    caption="Prev. Venda 15"
                    data-type="number"
                    :allow-header-filtering="false"
                    :allow-filtering="false"                    
                    alignment="center"
                />   
                <dx-column
                    data-field="regressao_30"
                    caption="Prev. Venda 30"
                    data-type="number"
                    :allow-header-filtering="false"
                    :allow-filtering="false"                    
                    alignment="center"
                />  
                <dx-column
                    data-field="regressao_45"
                    caption="Prev. Venda 45"
                    data-type="number"
                    :allow-header-filtering="false"
                    :allow-filtering="false"                    
                    alignment="center"
                />   
                <dx-column
                    data-field="regressao_60"
                    caption="Prev. Venda 60"
                    data-type="number"
                    :allow-header-filtering="false"
                    :allow-filtering="false"                    
                    alignment="center"
                />      
                <dx-paging :page-size="30" />
                <dx-pager :show-page-size-selector="true" :allowed-page-sizes="[8, 30, 50]" />
            </dx-data-grid>
        </div>        
    </v-container>
</template>

<style>
    .dx-datagrid .dx-row > td {
        font-size:12px;
    }
</style>

<script>
import Service from "@/services/ProdutoService";

import {
    DxDataGrid,
    DxColumn,
    DxPaging,
    DxPager,
    DxHeaderFilter,
    DxFilterRow,   
    DxColumnChooser,
    DxRemoteOperations,
    DxScrolling,
    DxExport
} from "devextreme-vue/data-grid";
import CustomStore from "devextreme/data/custom_store";

const store = new CustomStore({
    key: "iddemanda",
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
            return Service.getDemanda(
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
    onLoaded: function(e){
       document.getElementById("totalCount").innerHTML = "Registros: " + e.data.length
    }
});

export default {
    name: "DemandaProdutos",
    components: {
        DxDataGrid,
        DxColumn,
        DxPaging,
        DxPager,
        DxHeaderFilter,
        DxFilterRow,                
        DxColumnChooser,
        DxRemoteOperations,
        DxScrolling,
        DxExport
    },    
    data() {
        return {            
            dataSource: store,
            showFilterRow: true,                       
        };
    },
    computed: {
        height: function() {
            return window.innerHeight;
        }
    },
};
</script>