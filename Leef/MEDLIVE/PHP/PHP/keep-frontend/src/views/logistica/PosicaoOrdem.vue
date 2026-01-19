<template>
    <v-container fluid>
        <dx-data-grid
            :data-source="dataSource"
            :row-alternation-enabled="true"
            :allow-column-resizing="true"
            :column-resizing-mode="'widget'"
            :column-auto-width="true"
            :allow-column-reordering="true"
        >
            <dx-scrolling column-rendering-mode="virtual" mode="select"/>
            <dx-column-chooser :enabled="true"/>
            <dx-filter-row :visible="true" />
            <dx-load-panel :enabled="true"/>
            <dx-scrolling mode="infinite"/>
            <dx-export :enabled="true" />
            <dx-column                
                caption="Ordem Spark"
                data-field="externalnumber"
                data-type="string"
                :allow-filtering="true"
            /> 
            <dx-column                
                caption="Pedido"
                data-field="pedido"
                data-type="string"
                :allow-filtering="true"
            /> 
            <dx-column                
                caption="Prioridade"
                data-field="prio"
                data-type="number"
                :allow-filtering="true"
            />  
            <dx-column                
                caption="Emissão"
                data-field="emissao"
                data-type="date"
                :allow-filtering="true"
            /> 
            <dx-column                
                caption="Cliente"
                data-field="cliente"
                data-type="string"
                :allow-filtering="true"
                min-width="350"
            /> 
            <dx-column                
                caption="Cidade"
                data-field="cidade"
                data-type="string"
                :allow-filtering="true"
                min-width="150"
            /> 
            <dx-column                
                caption="UF"
                data-field="uf"
                data-type="string"
                :allow-filtering="true"
                min-width="80"
            /> 
            <dx-column                
                caption="Aviso"
                data-field="aviso"
                data-type="string"
                :allow-filtering="true"
            /> 
            <dx-column                
                caption="Transportadora"
                data-field="carriername"
                data-type="string"
                :allow-filtering="true"
            /> 
            <dx-column                
                caption="Valor"
                data-field="valor"
                data-type="currency"
                format="currency"
                alignment="right"
                :allow-filtering="true"
            /> 
            <dx-column                
                caption="Total Itens"
                data-field="totalitens"
                data-type="number"
                :allow-filtering="true"
                alignment="right"
            /> 
            <dx-column                
                caption="Atendidos"
                data-field="pos_atendida"
                data-type="number"
                :allow-filtering="true"
                alignment="right"
            /> 
            <dx-column                
                caption="% Atendido"
                data-field="percatend"
                data-type="string"
                :allow-filtering="true"
                alignment="right"
            /> 
            <dx-summary>
                <dx-total-item
                    column="valor"
                    summary-type="sum"
                    value-format="currency"
                />
                <dx-total-item
                    column="totalitens"
                    summary-type="sum"
                />
                <dx-total-item
                    column="pos_atendida"
                    summary-type="sum"
                />
                <dx-total-item
                    column="pedido"
                    summary-type="count"
                />
            </dx-summary>
        </dx-data-grid>
    </v-container>
</template>

<script>
import Service from "@/services/LogisticaService"
import {
    DxDataGrid,
    DxColumn,
    DxFilterRow,
    DxColumnChooser,
    DxScrolling,
    DxLoadPanel,
    DxTotalItem,
    DxSummary,
    DxExport
} from "devextreme-vue/data-grid";

export default {
   name: 'PosicaoOrdens',
   components: {
       DxDataGrid,
        DxColumn,
        DxFilterRow,
        DxColumnChooser,
        DxScrolling,
        DxLoadPanel,
        DxTotalItem,
        DxSummary,
        DxExport
   },
   data() {
        return {            
            dataSource: [],
            search: '',
            loading: false                         
        };
    },
    methods: {
        async carregar() {
            this.loading = true
            const response = await Service.getPosicaoOrdens()
            if (response.status == 200) {
                this.dataSource = response.data.dados
            }
            this.loading = false
        } 
    },
    mounted() {
        this.carregar()
    }
}
</script>