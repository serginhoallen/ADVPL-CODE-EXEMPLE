<template>
    <v-container fluid>
        <dx-data-grid
            ref="monitorGrid"
            :data-source="dataSource"
            :show-borders="true"                
            :allow-column-resizing="true"
            :allow-column-reordering="true"
            :repaint-changes-only="true"
            :word-wrap-enabled="true"
            :column-auto-width="true" 
            :remote-operations="true" 
            :rowAlternationEnabled="true"
            :height="height"
            @row-prepared="rowPrepared"  
            @toolbar-preparing="onToolbarPreparing($event)"                         
        >   
            <dx-scrolling column-rendering-mode="virtual" mode="select"/>              
            <dx-remote-operations :sorting="true" :paging="true" :filtering="true" />
            <dx-selection :mode="multiSelect ? 'multiple' : 'none'" show-check-boxes-mode="always" />                
            <dx-filter-row :visible="true" />
            <dx-column
                data-field="PEDIDO"
                caption="Pedido"
                data-type="string" 
                :width="80"
            />
            <dx-column
                data-field="EMISSAO"
                caption="Emissão"
                data-type="date" 
                :width="150"
            />
            <dx-column
                data-field="DATALIB"
                caption="Liberação"
                data-type="date" 
                :width="80"
            />
            <dx-column
                data-field="CODCLIENTE"
                caption="Cód. Cliente"
                :allow-filtering="true" 
                :width="100"              
            />
            <dx-column
                data-field="LOJA"
                caption="Loja"                                
                data-type="string"
                :allow-filtering="true" 
                :width="80"
            />
            <dx-column
                data-field="CLIENTE"
                caption="Nome"
                data-type="string"
                :allow-filtering="true"
            />
            <dx-column
                data-field="CIDADE"
                caption="Cidade"
                data-type="string"
                :allow-filtering="true"
            />
            <dx-column
                data-field="NOTA"
                caption="Nota Fiscal"
                data-type="string"
                :allow-filtering="true"
            />
            <dx-column
                data-field="TRANSPORTADORA"
                caption="Transportadora"
                data-type="string"
                :allow-filtering="true"
            />
            <dx-column
                data-field="VALOR"
                caption="Valor"
                data-type="number"
                format="currency"
                :precision="2"
                :allow-filtering="true"
                :width="200"
            />
            <dx-column
                data-field="STATUS_PROTHEUS"
                caption="Situação Protheus"
                data-type="string"
                :allow-filtering="true"
            />
            <dx-column
                data-field="STATUS_SPARK"
                caption="Situação WMS"
                data-type="string"
                :allow-filtering="true"
            />
            <dx-column                
                caption="Ações"
                cell-template="acoes"
                alignment="center"
            /> 
            <dx-paging :page-size="30" />
            <dx-pager :show-page-size-selector="true" :allowed-page-sizes="[8, 30, 50]" />
            <template #acoes="{ data }">
                <div>
                    <v-btn icon x-small @click="imprimir(data.data)" :disabled="!data.data.NOTA && !data.data.NOTA !== ''">
                        <v-icon color="blue">mdi-cloud-print</v-icon>   
                    </v-btn>
                </div>
            </template>
        </dx-data-grid>
        <v-overlay :value="overlay">
            <v-progress-linear indeterminate size="64" color="red"></v-progress-linear>
            <p class="text--center">Imprimindo Nota Fiscal</p>
        </v-overlay>
        <v-overlay :value="overlaySaoMiguel">
            <v-progress-linear indeterminate size="64" color="green"></v-progress-linear>
            <p class="text--center">Impressão São Miguel em andamento...</p>
        </v-overlay>
        <v-snackbar v-model="erro.visible" color="error" dark>
            <b>{{erro.mensagem}}</b>
        </v-snackbar>
    </v-container>
</template>

<script>
import Service from "@/services/LogisticaService";
import CustomStore from "devextreme/data/custom_store";
import { DxDataGrid, DxColumn, DxScrolling, DxRemoteOperations, DxFilterRow, DxPaging, DxPager, DxSelection } from "devextreme-vue/data-grid";

const store = new CustomStore({
    load: function(loadOptions) {
        
    }
});

export default {
   name: 'MonitorPedidos',
   components: {
       DxDataGrid,
       DxColumn,
       DxScrolling,
       DxRemoteOperations,
       DxFilterRow,
       DxPaging,
       DxPager,
       DxSelection
   },
   data() {
        return {            
            dataSource: store,
            showFilterRow: true,  
            filtroPublico: null, 
            overlay: false,
            overlaySaoMiguel: false,
            multiSelect: false,
            erro: {
                visible: false,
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
        rowPrepared(event) {
            if (event.rowType != 'data') return 

            switch (event.data.COD_STATUS_PROTHEUS) {
                case '0': event.rowElement.style.color = '#e30f0b'; break; //Em Aberto
                case '10': event.rowElement.style.color = '#7d8f06'; break; //Bloq Regra
                case '20': event.rowElement.style.color = '#736565'; break; //Bloq Estoque
                case '30': event.rowElement.style.color = '#695a05'; break; //Bloq Crédito
                case '40': event.rowElement.style.color = '#695a05'; break; //Bloq WMS
                case '50': event.rowElement.style.color = '#8f0791'; break; //Faturado
                case '60': event.rowElement.style.color = '#8f0791'; break; //Aguardando Execução
                // case '600': event.rowElement.style.color = '#312d75'; break;
                // case '800': event.rowElement.style.color = '#032b91'; break;
                // case '900': event.rowElement.style.color = '#03591e'; break;
            }
            event.rowElement.style.fontWeight = 'bold'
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
                return Service.getMonitor(
                    loadOptions.skip / loadOptions.take + 1,
                    loadOptions.take,
                    JSON.stringify(loadOptions.filter),
                    order,
                    this.filtroPublico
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
                    items: [ { value: null, text: 'Todos'}, { value: '000001', text: 'Público' }, { value: '000002', text: 'Privado' } ],
                    displayExpr: 'text',
                    valueExpr: 'value',
                    value: null,
                    onValueChanged: this.filtrarClientes.bind(this)
                }
            })
            e.toolbarOptions.items.push({
                location: 'before',
                widget: 'dxCheckBox',
                options: {
                    icon: 'refresh',
                    text: 'Multi Seleção',
                    onValueChanged: (e) => this.multiSelect = e.value
                }
            })
            e.toolbarOptions.items.push({
                location: 'center',
                widget: 'dxButton',
                options: {
                    icon: 'print',
                    type: "default",
                    stylingMode: "contained",
                    text: 'Imprimir Etiquetas São Miguel',
                    onClick: this.imprimirSaoMiguel.bind(this)
                }
            })
        },

        filtrarClientes(e) {
            this.filtroPublico = e.value
            this.refreshDataGrid()
        },

        refreshDataGrid() {
            this.$refs['monitorGrid'].instance.refresh();
        },

        imprimir(data) {
            this.overlay = true
            Service.downloadNotaFiscal('0101', data.NOTA).then(resp => {
                var fileURL = window.URL.createObjectURL(new Blob([resp.data]));
                var fileLink = document.createElement('a');
                fileLink.href = fileURL;
                fileLink.target = '_blank'
                fileLink.setAttribute('download', data.NOTA.trim() +'.pdf');
                document.body.appendChild(fileLink);
                fileLink.click();
            }).catch(err => {
                this.erro.mensagem = err.message
                this.erro.visible = true
            }).finally(() => {
                this.overlay = false
            })
        },

        imprimirSaoMiguel(data) {
            const selecionados = this.$refs['monitorGrid'].instance.getSelectedRowsData()
            let lista = [];
            if (selecionados.length == 0) {
                this.erro.mensagem = 'Nenhuma nota selecionada. Habilite a multi seleção'
                this.erro.visible = true
                return false
            }
            this.overlaySaoMiguel = true
            selecionados.forEach(item => {
                lista.push(item.NOTA)
            })
            Service.imprimirSaoMiguel(lista).then(resp => {
                this.$refs['monitorGrid'].instance.deselectAll()
            }).catch(err => {
                this.erro.mensagem = 'Não foi possível imprimir as etiquetas'
                this.erro.visible = true
            }).finally(() => {
                this.overlaySaoMiguel = false
            })
        }
    },
    mounted() {
        this.dataSource = new CustomStore({
            load: this.loadData
        })
    }
}
</script>