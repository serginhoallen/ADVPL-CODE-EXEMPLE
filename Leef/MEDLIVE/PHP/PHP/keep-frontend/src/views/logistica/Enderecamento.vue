<template>
    <v-container fluid>
        <dx-data-grid
            ref="enderecamentoGrid"
            :data-source="dataSource"
            :show-borders="true"                
            :allow-column-resizing="true"
            :allow-column-reordering="true"
            :repaint-changes-only="true"
            :rowAlternationEnabled="true"
            :word-wrap-enabled="true"
            :column-auto-width="true" 
            :remote-operations="true" 
            height="85vh"           
            @toolbar-preparing="onToolbarPreparing($event)"               
        >   
            <dx-scrolling column-rendering-mode="virtual" mode="select"/>              
            <dx-remote-operations :sorting="true" :paging="true" :filtering="true" />                
            <dx-filter-row :visible="true" />                        
            <dx-column
                data-field="DA_PRODUTO"
                caption="Cód. Produto"
                data-type="string" 
                :width="80"
            />
            <dx-column
                data-field="DA_LOCAL"
                caption="Local"
                data-type="string"
                alignment="center"
                :allow-filtering="true"
            />
            <dx-column
                data-field="DA_LOTECTL"
                caption="Lote"
                data-type="number"
                :allow-filtering="true"
            />
            <dx-column
                data-field="DA_DATA"
                caption="Data"
                data-type="date"
                :allow-filtering="true"
            />
            <dx-column
                data-field="DA_DOC"
                caption="Documento"
                data-type="string"
                :allow-filtering="true"
            />
            <dx-column
                data-field="produto.B1_DESC"
                caption="Produto"
                :allow-filtering="true" 
                :width="450"              
            />
            <dx-column
                data-field="fornecedor.A2_NOME"
                caption="Fornecedor"                                
                data-type="string"
                :allow-filtering="true" 
                :width="400"
            />
            <dx-column
                data-field="DA_NUMSEQ"
                caption="Sequência"
                data-type="string"
                :allow-filtering="true"
            />
            <dx-column
                data-field="DA_QTDORI"
                caption="Quantidade"
                data-type="number"
                :allow-filtering="true"
            />
            <dx-column
                data-field="DA_SALDO"
                caption="Saldo"
                data-type="number"
                :allow-filtering="true"
            />
            <dx-column                
                caption="Ações"
                data-field="R_E_C_N_O_"
                cell-template="acoes"
                alignment="center"
                :allow-filtering="false"
            />
            <dx-paging :page-size="30" />
            <dx-pager :show-page-size-selector="true" :allowed-page-sizes="[8, 30, 50]" />
            <template #acoes="{ data }">
                <div>
                    <v-btn icon small @click="doEnderecar(data, $event)" :disabled="data.data.DA_SALDO == 0">
                        <v-icon color="green">mdi-inbox-arrow-down</v-icon>   
                    </v-btn>
                </div>
            </template>
        </dx-data-grid>
        <v-snackbar v-model="alerta">{{mensagem}}</v-snackbar>
    </v-container>
</template>

<script>
import Service from "@/services/LogisticaService";
import CustomStore from "devextreme/data/custom_store";
import { DxDataGrid, DxColumn, DxScrolling, DxRemoteOperations, DxFilterRow, DxPaging, DxPager } from "devextreme-vue/data-grid";

export default {
   name: 'Enderecamento',
   components: {
       DxDataGrid,
       DxColumn,
       DxScrolling,
       DxRemoteOperations,
       DxFilterRow,
       DxPaging,
       DxPager
   },
   data() {
        return {          
            dataSource: null,
            showFilterRow: true,    
            alerta: false,
            mensagem: false,
            filtraBloqueados: false,
            filtraTipo: null                
        };
    },    
    mounted(){
        this.dataSource = new CustomStore({
            load: this.loadData,
            key: "R_E_C_N_O_"
        })
    },
    methods: {
        loadData(loadOptions) {
            let order;
            let semapaginacao = loadOptions.dataField !== undefined || loadOptions.isLoadingAll;
            if (loadOptions.sort) {
                order = loadOptions.sort[0].selector;
                if (loadOptions.sort[0].desc) {
                    order += "|desc";
                }
            }
            if(this.filtraBloqueados){
                if(loadOptions.filter){
                    loadOptions.filter.push("and")
                    loadOptions.filter.push(["DA_SALDO", ">", 0])
                }else{
                    loadOptions.filter = ["DA_SALDO", ">", 0]
                }
            }
            try {
                return Service.getEnderecamentos(
                    loadOptions.skip / loadOptions.take + 1,
                    loadOptions.take,
                    JSON.stringify(loadOptions.filter),
                    order,
                    this.filtraTipo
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
        onToolbarPreparing(e) {
            e.toolbarOptions.items.push({
                location: 'before',
                widget: 'dxCheckBox',
                options: {
                    width: 200,
                    text: 'Somente com Saldo',
                    onValueChanged: this.changeMode.bind(this)
                }
            }) 
            e.toolbarOptions.items.push({
                location: 'before',
                widget: 'dxSelectBox',
                options: {
                    width: 200,
                    items: [ { value: null, text: 'Todos'}, { value: 'N', text: 'Normais' }, { value: 'D', text: 'Devoluções' } ],
                    displayExpr: 'text',
                    valueExpr: 'value',
                    value: null,
                    onValueChanged: this.changeTipo.bind(this)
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

        changeTipo(e) {
            this.filtraTipo = e.value
            this.$refs['enderecamentoGrid'].instance.refresh();
        },

        changeMode(e) {            
            this.filtraBloqueados = e.value
            this.$refs['enderecamentoGrid'].instance.refresh();
        },     
        doEnderecar(dados) {
            let body = {
                filial: dados.data.DA_FILIAL,
                armazem: dados.data.DA_LOCAL,
                numseq: dados.data.DA_NUMSEQ,
                produto: dados.data.DA_PRODUTO
            }
            Service.callEnderecar(body).then(resp => {
                if (resp.status == 200) {
                    if (resp.data.erro) {
                        this.mensagem = "Falha ao endereçar a sequência " + body.numseq,
                        this.alerta = true
                    } else {
                        this.mensagem = "Sequência " + body.numseq + ' endereçada!',
                        this.alerta = true
                    }
                    this.refreshDataGrid()
                }
            })
        },
        refreshDataGrid() {
            this.$refs['enderecamentoGrid'].instance.refresh();
        }
    }
}
</script>