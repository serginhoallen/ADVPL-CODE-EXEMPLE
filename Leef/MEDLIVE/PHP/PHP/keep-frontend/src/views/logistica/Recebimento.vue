
    <template>
    <v-container fluid>
        <dx-data-grid
            :data-source="dataSource"
            :show-borders="true"
            :remote-operations="true"
            :allow-column-resizing="true"
            :allow-column-reordering="false"
            :repaint-changes-only="true"
            :word-wrap-enabled="true"
            :column-auto-width="true"
            :height="height"
        >            
            <dx-scrolling column-rendering-mode="virtual" mode="select"/>
            <dx-column-chooser :enabled="true"/>
            <dx-remote-operations :sorting="true" :paging="true" :filtering="true" :group-paging="true" :summary="true" />
            <dx-filter-row :visible="true" />
            <dx-export :enabled="true" />
            <dx-column                
                caption="Cód. Produto"
                data-field="item_nr"
                data-type="string"
                :max-width="90"
                :allow-filtering="true"
            /> 
            <dx-column                
                caption="Produto"
                data-field="descricao"
                data-type="string"
                :min-width="250"
                :allow-filtering="true"
            />  
            <dx-column                
                caption="Lote"
                data-field="lote"
                data-type="string"
                :allow-filtering="true"
            /> 
            <dx-column                
                caption="Validade"
                data-field="validade"
                data-type="date"
                :allow-filtering="true"
            /> 
            <dx-column                
                caption="Armazém"
                data-field="armazem"
                data-type="string"
                :allow-filtering="true"
            /> 
            <dx-column                
                caption="Saldo"
                data-field="saldo"
                :allow-filtering="true" 
                data-type="number"
            />
            <dx-column                
                caption="A Endereçar"
                data-field="aenderecar"
                :allow-filtering="true" 
                data-type="number"
            />
            <dx-column                
                caption="Recebimento"
                data-field="data_recebimento"
                data-type="date"
                :allow-filtering="true"
            />
            <dx-column                
                caption="Endereço"
                data-field="endereco"
                data-type="string"
                :allow-filtering="true"
            />
            <!-- <dx-column                
                caption="Açoes"
                data-field="chavenf"
                cell-template="imprimir"
                data-type="string"
                :allow-filtering="true"
                :allow-sorting="false"
            /> -->
            <dx-paging :page-size="30" />
            <dx-pager :show-page-size-selector="true" :allowed-page-sizes="[8, 30, 50]" />
            <!-- <template #imprimir="{ data }">
                <v-btn small icon @click="imprimir(data.text)"><v-icon color="secondary">mdi-cloud-print</v-icon></v-btn>
            </template> -->
        </dx-data-grid>
        <v-snackbar 
            type="error" 
            :value="alerta.visivel"
            dense 
        >
            {{ alerta.mensagem }}
        </v-snackbar>
    </v-container>
</template>

<script>
import Service from "@/services/LogisticaService";
import Compras from "@/services/ComprasService";
import {
    DxDataGrid,
    DxColumn,
    DxPaging,
    DxPager,
    DxFilterRow,
    DxRemoteOperations,
    DxColumnChooser,
    DxScrolling,
    DxExport
} from "devextreme-vue/data-grid";
import CustomStore from "devextreme/data/custom_store";

const store = new CustomStore({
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
            return Service.getRecebimentos(
                loadOptions.skip / loadOptions.take + 1,
                loadOptions.take,
                JSON.stringify(loadOptions.filter),
                order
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
});

export default {
    name: "Recebimento",
    components: {
        DxDataGrid,
        DxColumn,
        DxPaging,
        DxPager,
        DxFilterRow,
        DxRemoteOperations,
        DxColumnChooser,
        DxScrolling,
        DxExport
    },
    data() {
        return {
            dataSource: store,
            alerta: {
                visivel: false,
                mensagem: ''
            }  
        };
    },
    computed: {
        height: function() {
            return window.innerHeight - 100;
        }
    }, 
    methods: {
        imprimir(chave) {
            Compras.ImprimirNF(chave).then(resp => {
                const dec = new TextDecoder()
                let json = dec.decode(resp.data)
                try {
                    json = JSON.parse(json)
                } catch {
                    json = { erro: false }
                } finally {
                    if (resp.status == 200 && !json.erro) {
                        var blob = new Blob([resp.data], {type: 'application/pdf'});
                        var fileURL = window.URL.createObjectURL(blob);
                        var fileLink = document.createElement('a');
                        fileLink.href = fileURL;
                        fileLink.setAttribute('download', chave +'.pdf');
                        document.body.appendChild(fileLink);
                        fileLink.click();
                        chave = '';
                        this.alerta.visivel = false
                    } else {
                        this.alerta.visivel = true
                        this.alerta.mensagem = json.mensagem
                    }
                }
            }); 
        }
    }  
};
</script>

<style>
    .dx-datagrid .dx-row > td {
        font-size:11px;        
    } 

    td[role=columnheader] {  
        text-align: center!important ;
        vertical-align: text-top;
    }  
</style>