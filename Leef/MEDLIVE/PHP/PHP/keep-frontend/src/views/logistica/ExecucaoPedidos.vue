    <template>
    <v-container fluid>
        <dx-data-grid
            ref="execucaoPedGrid"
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
            @row-prepared="rowPrepared"
        >            
            <dx-scrolling column-rendering-mode="virtual" mode="virtual"/>
            <dx-column-chooser :enabled="true"/>
            <dx-remote-operations :sorting="true" :paging="true" :filtering="true" :group-paging="true" />
            <dx-filter-row :visible="true" />
            <dx-selection mode="multiple" show-check-boxes-mode="always" />
            <dx-column                
                caption="Pedido"
                data-field="C9_PEDIDO"
                data-type="string"
                :max-width="90"
                :allow-filtering="true"
                css-class="font-weight-bold"
            /> 
            <dx-column                
                caption="Emissão"
                data-field="C5_EMISSAO"
                data-type="date"
                :max-width="90"
                :allow-filtering="true"
                css-class="font-weight-bold"
            /> 
            <dx-column                
                caption="Data Hora"
                data-field="DATAHORA"
                data-type="datetime"
                :max-width="90"
                :allow-filtering="true"
                css-class="font-weight-bold"
            />
            <dx-column                
                caption="Cliente"
                data-field="A1_NOME"
                data-type="string"
                :max-width="350"
                :allow-filtering="true"
                css-class="font-weight-bold"
            /> 
            <dx-column                
                caption="Município"
                data-field="MUNICIPIO"
                data-type="string"
                :max-width="300"
                :allow-filtering="true"
                css-class="font-weight-bold"
            /> 
            <dx-column                
                caption="Vendedor"
                data-field="A3_NOME"
                data-type="string"
                :max-width="200"
                :allow-filtering="true"
                css-class="font-weight-bold"
            />  
            <dx-column                
                caption="Transportadora"
                data-field="A4_NOME"
                data-type="string"
                :max-width="200"
                :allow-filtering="true"
                css-class="font-weight-bold"
            />
            <dx-column                
                caption="Quant. Itens"
                data-field="QTDITENS"
                data-type="number"
                :max-width="90"
                :allow-filtering="true"
                css-class="font-weight-bold"
            /> 
            <dx-column                
                caption="Valor"
                data-field="TOT"
                data-type="number"
                format="currency"
                alignment="right"
                :max-width="90"
                :allow-filtering="true"
                css-class="font-weight-bold"
            /> 
            <dx-column                
                caption="Mensagem"
                data-field="MENSAGEM"
                data-type="string"
                :max-width="500"
                :allow-filtering="true"
                css-class="font-weight-bold"
            />
            <dx-paging :page-size="30" />
        </dx-data-grid>
        <v-dialog v-model="dialogResumo.visible" width="900" persistent>
            <v-card>
                <v-toolbar dense color="secondary" dark>
                    <v-toolbar-title>Resumo de Envio</v-toolbar-title>
                    <v-spacer></v-spacer>
                    <v-btn icon dark @click="dialogResumo.dados = []; dialogResumo.visible = false">
                        <v-icon>mdi-close</v-icon>
                    </v-btn>
                </v-toolbar>
                <v-card-text>
                    <v-data-table dense hide-default-footer                                   
                        :headers="dialogResumo.headers"
                        :items="dialogResumo.dados"
                        :items-per-page="1000"
                    />
                    <div class="d-flex mt-5">
                        <v-select
                            dense 
                            :items="prioridades"
                            label="Prioridade"
                            v-model="dialogResumo.prioridade"
                        />
                    </div>
                </v-card-text>
                <v-card-actions>
                    <v-spacer></v-spacer>
                    <v-btn dark :loading="dialogResumo.loading" color="success" class="my-2" @click.stop.prevent="encaminharSpark" :disabled="dialogResumo.prioridade === null">Confirmar</v-btn>
                </v-card-actions>
            </v-card>
        </v-dialog>
        <v-dialog v-model="dialogEstorno.visible" width="900" persistent>
            <v-card>
                <v-toolbar dense color="secondary" dark>
                    <v-toolbar-title>Estorno de Pedido/Ordem</v-toolbar-title>
                    <v-spacer></v-spacer>
                    <v-btn icon dark @click="closeEstorno">
                        <v-icon>mdi-close</v-icon>
                    </v-btn>
                </v-toolbar>
                <v-container fluid>
                    <v-row>
                        <v-col>
                            <v-text-field dense label="Digite a Ordem" v-model="dialogEstorno.ordemSep"></v-text-field>
                        </v-col>
                        <v-col>
                            <v-btn color="success" dark @click="buscarOrdem">Buscar</v-btn>
                        </v-col>
                    </v-row>
                    <v-row>
                        <v-col>
                            <v-data-table dense hide-default-footer                                   
                                :headers="dialogEstorno.headers"
                                :items="dialogEstorno.dados"
                                :items-per-page="1000"
                                :loading="dialogEstorno.loading"
                            />
                        </v-col>
                    </v-row>
                </v-container>
                <v-card-actions class="pb-2 justify-center">
                    <v-btn color="orange" :disabled="dialogEstorno.dados.length === 0" @click="estornar">Estornar</v-btn>
                </v-card-actions>
            </v-card>
        </v-dialog>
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
    DxScrolling,
    DxSelection
} from "devextreme-vue/data-grid";
import CustomStore from "devextreme/data/custom_store";

export default {
    name: "ExecucaoPedidos",
    components: {
        DxDataGrid,
        DxColumn,
        DxPaging,
        DxFilterRow,
        DxRemoteOperations,
        DxColumnChooser,
        DxScrolling,
        DxSelection
    },
    data() {
        return {
            dataSource: null,
            filtroPublico: null,
            filtrotermolabil: false,
            dialogResumo: {
                headers: [
                    {text: 'Pedido', align: 'start', sortable: true, value: 'C9_PEDIDO'},
                    {text: 'Cliente', align: 'start', sortable: true, value: 'A1_NOME'},
                    {text: 'Transportadora', align: 'start', sortable: true, value: 'A4_NOME'}
                ],
                dados: [],
                visible: false,
                prioridade: null,
                loading: false
            },
            toast: {
                visible: false,
                mensagem: '',
                color: 'success'
            },
            dialogEstorno: {
                visible: false,
                ordemSep: null,
                headers: [
                    {text: 'Pedido', align: 'start', sortable: true, value: 'C9_PEDIDO'},
                    {text: 'Produto', align: 'start', sortable: true, value: 'C9_PRODUTO'},
                    {text: 'Lote', align: 'start', sortable: true, value: 'C9_LOTECTL'},
                    {text: 'Quantidade', align: 'end', sortable: true, value: 'C9_QTDLIB'},
                ],
                dados: [],
                loading: false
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
                    text: 'Estornar Pedido/Ordem',
                    icon: 'repeat',
                    onClick: this.openEstorno.bind(this)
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
                location: 'center',
                widget: 'dxButton',
                options: {
                    text: 'Encaminhar para SPARK',
                    type: "default",
                    stylingMode: "contained",
                    onClick: this.openResumo.bind(this)
                }
            })
            e.toolbarOptions.items.push({
                location: 'after',
                widget: 'dxCheckBox',
                options: {
                    width: 140,
                    text: 'Apenas Termolábil',
                    onValueChanged: this.filtroTermolabil.bind(this)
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
            this.$refs['execucaoPedGrid'].instance.refresh();
        },

        openResumo(){
            this.dialogResumo.dados = this.$refs['execucaoPedGrid'].instance.getSelectedRowsData()
            this.dialogResumo.prioridade = null
            if (this.dialogResumo.dados.length > 0) {
                this.dialogResumo.visible = true
            }
        },

        filtroTermolabil(e) {
            this.filtrotermolabil = e.value
            this.refreshDataGrid()
        },

        filtrarClientes(e) {
            this.filtroPublico = e.value
            this.refreshDataGrid()
        },

        openEstorno() {
            this.dialogEstorno.visible = true
        },

        closeEstorno() {
            this.dialogEstorno.ordemSep = null
            this.dialogEstorno.dados = []
            this.dialogEstorno.visible = false
        },

        estornar() {
            if (this.dialogEstorno.ordemSep && this.dialogEstorno.ordemSep != '') {
                this.dialogEstorno.loading = true
                Service.estornarOrdem(this.dialogEstorno.ordemSep).then(resp => {
                    if (!resp.data.erro) {
                        this.toast.color = 'success'
                        this.toast.mensagem = resp.data.mensagem
                        this.closeEstorno()
                    } else {
                        this.toast.color = 'error'
                        this.toast.mensagem = resp.data.mensagem
                    }
                    this.toast.visible = true
                }).catch(error => {
                    this.toast.color = 'error'
                    this.toast.mensagem = 'Erro na Solicitação'
                    this.toast.visible = true 
                }).finally(() => {
                    this.dialogEstorno.loading = false
                });
            }
        },

        buscarOrdem() {
            if (this.dialogEstorno.ordemSep && this.dialogEstorno.ordemSep != '') {
                this.dialogEstorno.loading = true
                Service.buscaItensOrdem(this.dialogEstorno.ordemSep).then(resp => {
                    if (!resp.data.erro) {
                       this.dialogEstorno.dados = resp.data.dados
                    }
                }).catch(error => {
                    this.toast.color = 'error'
                    this.toast.mensagem = 'Erro na Solicitação'
                    this.toast.visible = true 
                }).finally(() => {
                    this.dialogEstorno.loading = false
                });
            }
        },

        async encaminharSpark() {
            this.dialogResumo.loading = true
            let dados = {
                pedidos: [],
                prioridade: this.dialogResumo.prioridade
            };
            this.dialogResumo.dados.forEach(item => {
                dados.pedidos.push({
                    pedido: item.C9_PEDIDO,
                    cliente: item.A1_COD,
                    loja: item.A1_LOJA
                })
            })
            const response = await Service.gerarOrdens(dados)
            if (response.status == 200) {
                const erros = response.data.dados.filter(i => i.erro == true)
                if (erros.length == 0) {
                    this.toast.color = 'success'
                    this.toast.mensagem = 'Pedidos encaminhados ao SPARK'
                } else {
                    let mensagem = []
                    this.toast.color = 'error'
                    erros.forEach(i => {
                        mensagem.push(i.mensagem)
                    })
                    this.toast.mensagem = mensagem.join('|')
                    console.info(mensagem);
                }
                this.toast.visible = true 
                this.refreshDataGrid()
                this.dialogResumo.visible = false
            } else {
                this.toast.color = 'error'
                this.toast.mensagem = response.data.mensagem
                this.toast.visible = true 
            }
            this.dialogResumo.loading = false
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
                return Service.getExecucaoPedidos(
                    loadOptions.skip / loadOptions.take + 1,
                    loadOptions.take,
                    JSON.stringify(loadOptions.filter),
                    order,
                    this.filtroPublico,
                    this.filtrotermolabil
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

        rowPrepared(event) {
            if (event.rowType != 'data') return 

            if (event.data.TERMOLABIL == 'Sim') {
                event.rowElement.style.color = 'blue'
            }
        },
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