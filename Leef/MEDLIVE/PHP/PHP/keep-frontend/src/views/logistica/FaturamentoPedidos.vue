    <template>
    <v-container fluid>
        <dx-data-grid
            ref="faturamentoGrid"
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
            <dx-selection mode="multiple" show-check-boxes-mode="always" />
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
                caption="Volumes"
                data-field="volumes_pedido"
                data-type="number"
                :width="80"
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
                caption="Município"
                data-field="municipio"
                data-type="string"
                :max-width="350"
                :allow-filtering="true"
                css-class="customCell"
            />
            <dx-column                
                caption="Transportadora"
                data-field="transportadora"
                data-type="string"
                :max-width="100"
                :allow-filtering="true"
                css-class="customCell"
            />
            <dx-column                 
                caption="Aviso"
                data-field="aviso_fat"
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
            <dx-paging :page-size="30" />
        </dx-data-grid>
        <v-snackbar dark :color="toast.color" v-model="toast.visible" multi-line>{{ toast.mensagem }}</v-snackbar>
        <v-overlay :value="overlay">
            <v-progress-linear indeterminate size="64" color="red"></v-progress-linear>
            <p class="text--center">Gerando Nota Fiscal e Transmitindo</p>
        </v-overlay>
        <v-dialog v-model="errorDialog.visible" width="500px">
            <v-card>
                <v-toolbar dense color="error" dark>
                    <v-toolbar-title>{{ errorDialog.dados.length + ' erros ocorreram' }}</v-toolbar-title>
                    <v-spacer></v-spacer>
                    <v-btn icon dark @click="errorDialog.visible = false">
                        <v-icon>mdi-close</v-icon>
                    </v-btn>
                </v-toolbar>
                <v-container>
                    <v-row v-for="(erro, ix) in errorDialog.dados" :key="ix">
                        <v-col>
                            {{ erro.mensagem }}
                        </v-col>
                    </v-row>
                </v-container>
            </v-card>
        </v-dialog>
        <v-dialog v-model="msgDlg.visible" width="500px" persistent>
            <v-card>
                <v-toolbar dense color="primary" dark>
                    <v-toolbar-title>Adicionar Mensagem da Expedição</v-toolbar-title>
                </v-toolbar>
                <v-container>
                    <v-form ref="msgForm">
                        <v-row>
                            <v-col>
                                <v-text-field v-model="msgDlg.notafiscal" label="Nota Fiscal" :rules="[$store.state.rules.requiredString]" type="number"/>
                            </v-col>
                        </v-row>
                        <v-row>
                            <v-col>
                                <v-textarea v-model="msgDlg.mensagem" label="Mensagem" :rules="[$store.state.rules.requiredString]" :rows="4" />
                            </v-col>
                        </v-row>
                    </v-form>
                </v-container>
                <v-card-actions>
                    <v-spacer></v-spacer>
                    <v-btn :loading="msgDlg.loading" color="green" dark class="my-2" @click="cancelarMensagem"><v-icon left>mdi-close</v-icon>Cancelar</v-btn>
                    <v-btn :loading="msgDlg.loading" color="error" class="my-2" @click="salvarMensagem"><v-icon left>mdi-floppy</v-icon>Salvar</v-btn>
                </v-card-actions>
            </v-card>
        </v-dialog>
        <confirm-dialog v-model="confirmDialog.visible" @result="handleConfirm($event)">
            <br>
            <h3>{{ confirmDialog.mensagem }}</h3>
            <br>
        </confirm-dialog>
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
import { DxCheckBox } from 'devextreme-vue/check-box';
import CustomStore from "devextreme/data/custom_store";
import Moment from 'moment'
import ConfirmDialog from '@/components/Shared/ConfirmDialog'

export default {
    name: "FaturamentoPedidos",
    components: {
        DxDataGrid,
        DxColumn,
        DxPaging,
        DxFilterRow,
        DxRemoteOperations,
        DxColumnChooser,
        DxScrolling,
        DxSelection,
        ConfirmDialog
    },
    data() {
        return {
            ultimaAtt: null,
            dataSource: null,
            faturados: null,
            overlay: false,
            toast: {
                visible: false,
                mensagem: '',
                color: 'success'
            },
            errorDialog: {
                visible: false,
                dados: []
            },
            confirmDialog: {
                mensagem: '',
                visible: false
            },
            msgDlg: {
                loading: false,
                visible: false,
                notafiscal: '',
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
        onToolbarPreparing(e) {
            e.toolbarOptions.items.push({
                location: 'after',
                widget: 'dxButton',
                options: {
                    text: 'Add. Mensagem Expedição',
                    icon: 'message',
                    type: "success",
                    stylingMode: "contained",
                    onClick: this.openMessageDlg.bind(this)
                }
            })
            e.toolbarOptions.items.push({
                location: 'after',
                widget: 'dxButton',
                options: {
                    text: 'Última',
                    icon: 'refresh',
                    onClick: this.refreshDataGrid.bind(this)
                }
            })
            e.toolbarOptions.items.push({
                location: 'before',
                widget: 'dxCheckBox',
                options: {
                    width: 200,
                    text: 'Somente Já Faturados',
                    onValueChanged: this.changeMode.bind(this)
                }
            }) 
            e.toolbarOptions.items.push({
                location: 'center',
                widget: 'dxButton',
                options: {
                    text: 'Faturar Selecionados',
                    type: "default",
                    stylingMode: "contained",
                    onClick: this.handleGeraDoc.bind(this)
                }
            })
        },

        changeMode(event) {
            if (event.value) {
                this.faturados = true
            } else {
                this.faturados = null
            }
            this.refreshDataGrid()
        },

        refreshDataGrid() {
            this.ultimaAtt = Moment(new Date).format('HH:mm:ss');
            this.$refs['faturamentoGrid'].instance.refresh();
        },

        openMessageDlg() { 
            this.msgDlg.visible = true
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
                    null,
                    this.faturados,
                    '0101'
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
            if (event.data.refaturamento == 1) {
                event.rowElement.style.color = 'orange'
            }
        },

        handleGeraDoc(dados) {
            const selected = this.$refs['faturamentoGrid'].instance.getSelectedRowsData()
            const refaturamentos = selected.filter((item) => {
                return item.refaturamento == 1
            }).flatMap(x => x.pedido)
            if (refaturamentos.length > 0) {
                this.confirmDialog.mensagem = "Os pedidos " + refaturamentos.join(', ') + " já forma faturados uma vez. Confirma o refaturamento?"
                this.confirmDialog.visible = true
            } else {
                this.geradoc()
            }
        },

        handleConfirm(event) {
            if (!event) return
            this.geradoc()
        },

        async geradoc() {
            const selected = this.$refs['faturamentoGrid'].instance.getSelectedRowsData()
            this.overlay = true;
            const response = await Service.gerarDoc(selected)
            if (response.status == 200) {
                this.errorDialog.dados = response.data.dados
                this.errorDialog.visible = this.errorDialog.dados.length > 0

                this.toast.color = 'success'
                this.toast.mensagem = response.data.mensagem
            } else {
                this.toast.color = 'error'
                this.toast.mensagem = response.data.mensagem
            }
            this.toast.visible = true
            this.overlay = false
            this.refreshDataGrid()
        },

        cancelarMensagem() {
            this.$refs.msgForm.reset(); 
            this.msgDlg.visible = false;
        },

        salvarMensagem() {
            if (!this.$refs.msgForm.validate()) return
            this.msgDlg.loading = true
            Service.addMensagemExpedicao({notafiscal: this.msgDlg.notafiscal, mensagem: this.msgDlg.mensagem}).then(resp => {
                console.log(resp)
                this.toast.color = resp.data.erro ? 'error' : 'success'
                this.toast.mensagem = resp.data.mensagem
                this.toast.visible = true
                if (!resp.data.erro) {
                    this.$refs.msgForm.reset()
                    this.msgDlg.visible = false
                }
            }).finally(() =>{
                this.msgDlg.loading = false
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

<style>
    .customCell {
        font-size: 15px !important;        
    } 

    td[role=columnheader] {  
        text-align: center!important ;
        vertical-align: text-top;
    } 
</style>