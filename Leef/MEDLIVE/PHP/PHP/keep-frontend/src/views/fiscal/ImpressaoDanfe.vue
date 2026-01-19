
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
                <dx-scrolling column-rendering-mode="virtual" mode="select"/>              
                <dx-remote-operations :sorting="true" :paging="true" :filtering="true" />                
                <dx-filter-row :visible="true" />                        
                <dx-column
                    data-field="F2_DOC"
                    caption="Número Nota"
                    data-type="string"
                    :allow-filtering="true"
                    alignment="center"               
                />
                <dx-column
                    data-field="F2_EMISSAO"
                    caption="Emissão"
                    data-type="date"
                    :allow-filtering="true"  
                    format="dd/MM/yyyy" 
                    sortOrder="desc"  
                    width="100px"        
                />
                <dx-column
                    data-field="F2_CLIENTE"
                    caption="Cliente"
                    :allow-filtering="true"               
                />
                 <dx-column
                    data-field="F2_LOJA"
                    caption="Loja"                                
                    data-type="string"
                    :allow-filtering="true" 
                />
                <dx-column
                    data-field="cliente.A1_NOME"
                    caption="Nome"
                    data-type="string"
                    
                    :allow-filtering="false"
                />
                <dx-column
                    data-field="F2_CHVNFE"
                    caption="Chave"
                    data-type="string"
                    :allow-filtering="true"
                />
                <dx-column
                    data-field="F2_CHVNFE"
                    caption="Imprimir"
                    data-type="string"
                    :allow-filtering="false"
                    cell-template="imprimir"
                    alignment="center"
                />
                <dx-paging :page-size="30" />
                <dx-pager :show-page-size-selector="true" :allowed-page-sizes="[8, 30, 50]" />
                <template #imprimir="{ data }">
                    <v-btn icon @click="imprimir(data.text)"><v-icon color="secondary">mdi-cloud-print</v-icon></v-btn>
                </template>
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
import Service from "@/services/FaturamentoService";

import {
    DxDataGrid,
    DxColumn,
    DxPaging,
    DxPager,
    DxFilterRow,   
    DxRemoteOperations,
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

        if (loadOptions.filter) {
            loadOptions.filter.map((value) => {
                if (typeof(value) === 'object') {
                    value[2] = value[0] == 'F2_EMISSAO' ? value[2].replace(/-/g, '') : value[2]
                }
            })
        }

        try {
            return Service.getNotas(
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
    name: "ImpressaoDanfe",
    components: {
        DxDataGrid,
        DxColumn,
        DxPaging,
        DxPager,
        DxFilterRow,    
        DxRemoteOperations,
        DxScrolling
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
    methods: {
        imprimir(chave) {
            Service.imprimirDanfe(chave).then(resp => {
                var fileURL = window.URL.createObjectURL(new Blob([resp.data]));
                var fileLink = document.createElement('a');
                fileLink.href = fileURL;
                fileLink.setAttribute('download', chave +'.pdf');
                document.body.appendChild(fileLink);
                fileLink.click();
            });   
        }
    }
};
</script>