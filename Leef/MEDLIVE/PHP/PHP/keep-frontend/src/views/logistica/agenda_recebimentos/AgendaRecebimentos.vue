
    <template>
    <v-container fluid>
        <dx-data-grid
            ref="divergenciaGrid"
            :data-source="dataSource"
            :show-borders="true"
            :remote-operations="true"
            :allow-column-resizing="true"
            :allow-column-reordering="false"
            :repaint-changes-only="true"
            :word-wrap-enabled="true"
            :column-auto-width="true"
            :height="height"
            @toolbar-preparing="onToolbarPreparing($event)"
        >            
            <dx-scrolling column-rendering-mode="virtual" mode="virtual"/>
            <dx-remote-operations :sorting="true" :paging="true" :filtering="true" :group-paging="true" />
            <dx-filter-row :visible="true" />
            <dx-column                
                caption="Nota Fiscal"
                data-field="notafiscal.F1_DOC"
                data-type="string"
                :max-width="90"
                :allow-filtering="true"
            />
            <dx-column                
                caption="Emissão"
                data-field="notafiscal.F1_EMISSAO"
                data-type="date"
                :max-width="90"
                :allow-filtering="true"
            />
            <dx-column                
                caption="Digitação"
                data-field="notafiscal.F1_DTDIGIT"
                data-type="date"
                :max-width="90"
                :allow-filtering="true"
            />
            <dx-column                
                caption="Fornecedor"
                data-field="notafiscal.fornecedor.A2_NOME"
                data-type="string"
                :max-width="350"
                :allow-filtering="true"
                :allow-updating="false"
            /> 
            <dx-column                
                caption="Transportadora"
                data-field="transportadora"
                data-type="string"
                :max-width="350"
                :allow-filtering="true"
                :allow-updating="false"
            /> 
            <dx-column                
                caption="Espécie"
                data-field="notafiscal.F1_ESPECIE"
                data-type="string"
                :max-width="90"
                :allow-filtering="true"
                :allow-updating="false"
            /> 
            <dx-column                
                caption="Volumes"
                data-field="notafiscal.F1_VOLUME1"
                data-type="number"
                :max-width="90"
                :allow-filtering="true"
                :allow-updating="false"
            /> 
            <dx-column                
                caption="Data Prevista"
                data-field="data_prevista"
                data-type="date"
                :max-width="100"
                :allow-filtering="true"
                format="shortDateShortTime"
                :editorOptions ="{ type: 'datetime' }"
            /> 
            <dx-column                
                caption="Situação"
                data-field="status"
                data-type="string"
                :max-width="80"
                :allow-filtering="true"
            /> 
            <dx-column                
                caption="Observacoes"
                data-field="observacoes"
                data-type="string"
                :max-width="300"
                :allow-filtering="true"
            /> 
            <dx-column                
                caption="Ações"
                data-field="idagendamento"
                data-type="string"
                cell-template="acoes"
                :allow-filtering="true"
                alignment="center"
            /> 
            <dx-paging :page-size="30" />
            <template #acoes="{ data }">
                <div>
                    <v-btn icon small :disabled="data.data.status_code == 'R' || data.data.status_code == 'C'">
                        <v-icon color="green" @click.prevent="receber(data.data.idagendamento)">mdi-call-received</v-icon>   
                    </v-btn>
                    <v-btn icon small :disabled="data.data.status_code != 'A' && data.data.status_code != 'N'" @click.prevent="dialog.mode = 'E'; dialog.dados = {...data.data}; dialog.visible = true">
                        <v-icon color="secondary">mdi-pencil</v-icon>   
                    </v-btn>
                    <v-btn icon small :disabled="data.data.status_code != 'A' && data.data.status_code != 'N'" @click.prevent="preDelete = data.data.idagendamento; modalDelete = true;">
                        <v-icon color="red">mdi-trash-can</v-icon>   
                    </v-btn>
                    <v-btn icon small @click.prevent="imprimir(data.data.notafiscal.F1_CHVNFE)" :disabled="!data.data.notafiscal.F1_CHVNFE">
                        <v-icon color="black">mdi-cloud-print</v-icon>
                    </v-btn>
                    <v-btn icon small @click.prevent="verProdutos(data.data.notafiscal.F1_CHVNFE)" :ref="'dialog_' + data.data.idagendamento">
                        <v-icon color="blue">mdi-card-text-outline</v-icon>   
                    </v-btn>
                </div>
            </template>
            <dx-summary>
                <dx-total-item
                    column="notafiscal.F1_DOC"
                    summary-type="count"
                />
                <dx-total-item
                    column="notafiscal.F1_VOLUME1"
                    summary-type="sum"
                />
            </dx-summary>
        </dx-data-grid>
        <!-- Dialogo Cadastro -->
        <dlg-cad-agendamento v-model="dialog.visible" :mode="dialog.mode" :data="dialog.dados" @result="finishCad"/>
        <!-- Dialogo Confirmação Exclusão -->
        <confirm-dialog v-model="modalDelete" @result="excluir" >
            <br>
            <h2>Tem certeza que deseja excluir o agendamento? </h2>
            <br>
        </confirm-dialog>
        <!-- Dialogo Itens -->
        <v-dialog v-model="dialogItens.visible" persistent max-width="1000px">
            <v-card>
                <v-toolbar dark color="primary" dense>
                    <v-btn small icon dark @click="dialogItens.visible = false; dialogItens.dados = []">
                        <v-icon>mdi-close</v-icon>
                    </v-btn>
                    <v-toolbar-title>Detalhes</v-toolbar-title>                          
                    <v-spacer></v-spacer>
                    <v-text-field                
                        v-model="dialogItens.search"
                        prepend-icon="mdi-magnify"
                        label="Buscar"                
                        single-line                    
                        hide-details 
                        dense
                        class="float-right search" 
                    />
                </v-toolbar>
                <v-card-text>
                    <v-data-table                                    
                        :headers="dialogItens.headers"
                        :items="dialogItens.dados"
                        :search="dialogItens.search" 
                        :loading="dialogItens.loading">
                        <template v-slot:[`item.qtd_notificada`]="{item}">
                            {{ Number(item.qtd_notificada).toLocaleString() }}
                        </template> 
                        <template v-slot:[`item.qtd_recebida`]="{item}">
                            {{ Number(item.qtd_recebida).toLocaleString() }}
                        </template> 
                        <template v-slot:[`item.situacao`]="{item}">
                            {{ getSituacao(item.situacao) }}
                        </template> 
                    </v-data-table>
                </v-card-text>
            </v-card>
        </v-dialog>
        <v-snackbar v-model="toast.visible" :color="toast.color" dark>{{ toast.mensagem }}</v-snackbar>
    </v-container>
</template>

<script>
import Service from "@/services/LogisticaService";
import Compras from "@/services/ComprasService";
import {
    DxDataGrid,
    DxColumn,
    DxPaging,
    DxFilterRow,
    DxRemoteOperations,
    DxScrolling,
    DxSummary,
    DxTotalItem
} from "devextreme-vue/data-grid";
import CustomStore from "devextreme/data/custom_store";
import DlgCadAgendamento from './DlgCadAgendamento.vue';
import ConfirmDialog from '@/components/Shared/ConfirmDialog'

export default {
    name: "AgendaRecebimentos",
    components: {
        DxDataGrid,
        DxColumn,
        DxPaging,
        DxFilterRow,
        DxRemoteOperations,
        DxScrolling,
        DxSummary,
        DxTotalItem,
        DlgCadAgendamento,
        ConfirmDialog
    },
    data() {
        return {
            dataSource: null,
            visualProduto: false,
            notas: [],
            dialog: {
                visible: false,
                mode: null,
                dados: {}
            },
            toast: {
                visible: false,
                mensagem: '',
                color: ''
            },
            preDelete: null,
            modalDelete: false,
            dialogItens: {
                visible: false,
                dados: [],
                headers: [
                    {text: 'Código', align: 'start', sortable: true, value: 'codigo'},
                    {text: 'Produto', align: 'start', sortable: true, value: 'descricao'},
                    {text: 'Lote', align: 'start', sortable: true, value: 'lote'},
                    {text: 'Notificado', align: 'end', sortable: true, value: 'qtd_notificada'},
                    {text: 'Recebido', align: 'end', sortable: true, value: 'qtd_recebida'},
                    {text: 'Situação', align: 'start', sortable: true, value: 'situacao'}
                ],
                search: '',
                loading: false
            },
            filtroNaoAgendados: false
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
                    icon: 'refresh',
                    stylingMode: 'contained',
                    text: 'Atualizar',
                    type: 'default',
                    onClick: this.refreshDataGrid.bind(this)
                }
            })
            e.toolbarOptions.items.push({
                location: 'before',
                widget: 'dxButton',
                name: 'btInserir',
                options: {
                    icon: 'plus',
                    stylingMode: 'contained',
                    text: 'Novo agendamento',
                    type: 'success',
                    onClick: (e) => {this.dialog.mode = 'I'; this.dialog.visible = true; this.dialog.dados = {}}
                }
            })
            e.toolbarOptions.items.push({
                location: 'before',
                widget: 'dxCheckBox',
                options: {
                    width: 135,
                    text: 'Não agendados',
                    onValueChanged: this.filtrarNaoAgendados.bind(this)
                }
            })
        },
        filtrarNaoAgendados(e) {
            this.filtroNaoAgendados = e.value
            this.refreshDataGrid()
        },
        changeMode(e) {
            this.visualProduto = e.value
        },
        refreshDataGrid() {
            this.$refs['divergenciaGrid'].instance.refresh();
        },
        openDialog(mode) {
            console.log(event)
            this.dialog.visible = true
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
                return Service.getAgendamentoRec(
                    loadOptions.skip / loadOptions.take + 1,
                    loadOptions.take,
                    JSON.stringify(loadOptions.filter),
                    order,
                    this.filtroNaoAgendados
                ).then(resp => {
                    resp.data.dados.data.forEach(i => {
                        if (i.data_prevista) {
                            i.data_prevista = this.$moment(i.data_prevista).format('YYYY-MM-DD HH:mm')
                        }
                    })
                    return {
                        data: resp.data.dados.data,
                        totalCount: semapaginacao ? resp.data.dados.length : resp.data.dados.total,
                        summary: [resp.data.dados.total, resp.data.dados.totalvolumes]
                    };
                });
            } catch (error) {
                throw new Error("Data Loading Error");
            }
        },
        
        receber(id) {
            Service.putAgendamentoRec({status_code: 'R'}, id).then(resp => {
                if (resp.status == 200) {
                    this.refreshDataGrid()
                    this.dialog = {
                        dados: {},
                        visible: false,
                        mode: ''
                    }
                    this.toast.color = 'green'
                    this.toast.mensagem = 'Recebido com sucesso!'
                    this.toast.visible = true
                }
            })
        },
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
                    } else {
                        this.toast.color = 'red'
                        this.toast.mensagem = json.mensagem
                        this.toast.visible = true
                    }
                }
            });   
        },
        excluir(event) {
            if (!event) {
                this.preDelete = null
                return
            }
            Service.delAgendamentoRec(this.preDelete)
                .then(resp => {
                    if (resp.status == 200) {
                        this.refreshDataGrid()
                        this.toast.color = 'green'
                        this.toast.mensagem = 'Registro excluído'
                        this.toast.visible = true
                    }
                })
                .finally(() => {
                    this.preDelete = null
                    this.modalDelete = false
                })
        },
        async verProdutos(chave) {
            this.dialogItens.visible = true
            this.dialogItens.loading = true
            const response = await Service.getProdutosAgendamentoRec(chave)
            if (response.status == 200) {
                this.dialogItens.dados = response.data.dados
                console.log(this.dialogItens.dados)
            }
            this.dialogItens.loading = false
        },
        getSituacao(sit) {
            switch (sit) {
                case 'RAW': return 'Bruto';
                case 'FINISHED': return 'Finalizado';
                case 'PROCESSING': return 'Executando';
                case 'GOODS_TO_COME': return 'Por Vir';
            }
        },
        finishCad(event) {
            this.toast = event
            if (!event.erro) {
                this.refreshDataGrid()
                this.dialog.visible = false
            }
        }
    },
    mounted() {
        this.dataSource = new CustomStore({
            key: 'idagendamento',
            load: this.loadData
        })
    }
}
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