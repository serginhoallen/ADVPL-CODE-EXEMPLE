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
        >            
            <dx-scrolling column-rendering-mode="virtual" mode="virtual"/>
            <dx-column-chooser :enabled="true"/>
            <dx-remote-operations :sorting="true" :paging="true" :filtering="true" :group-paging="true" />
            <dx-filter-row :visible="true" />
            <dx-column                
                caption="Pedido Pharmalink"
                data-field="numeroPedidoPharmaLink"
                data-type="string"
                :max-width="90"
                :allow-filtering="true"
                css-class="font-weight-bold"
            /> 
            <dx-column                
                caption="Projeto"
                data-field="Projeto"
                data-type="string"
                :max-width="90"
                :allow-filtering="true"
                css-class="font-weight-bold"
            /> 
            <dx-column                
                caption="Codigo"
                data-field="Codigo"
                data-type="string"
                :allow-filtering="true"
                css-class="font-weight-bold"
            /> 
            <dx-column                
                caption="Loja"
                data-field="Loja"
                data-type="string"
                :allow-filtering="true"
                css-class="font-weight-bold"
            />
            <dx-column                
                caption="Nome"
                data-field="Nome"
                data-type="string"
                :allow-filtering="true"
                css-class="font-weight-bold"
            />
            <dx-column                
                caption="CNPJ"
                data-field="cnpjEntrega"
                data-type="string"
                :allow-filtering="true"
                css-class="font-weight-bold"
            /> 
            <dx-column                
                caption="Ações"
                data-field="acoes"
                data-type="string"
                :allow-filtering="false"
                css-class="font-weight-bold"
                cell-template="acoes"
                width="100"
            /> 
            <dx-paging :page-size="30" />
            <template #acoes="{ data }">
                <div class="d-flex align-self-center justify-center">
                    <v-btn icon small>
                        <v-icon color="blue" @click="openConverter(data)">mdi-handshake</v-icon>   
                    </v-btn>
                </div>
            </template>
        </dx-data-grid>
        <v-dialog v-model="dlgConverter.show" persistent>
            <v-card>
                <v-toolbar color="primary" dark dense>
                    <v-toolbar-title>Converter em Cotação (Pedido {{ dlgConverter.dados.numeroPedidoPharmaLink }})</v-toolbar-title>
                </v-toolbar>
                <v-card-text>
                    <div v-if="!dlgConverter.dados.Codigo">
                        <v-alert color="red" dense dark class="mt-2">
                            <v-row>
                                <span class="align-self-center">O solicitante do pedido ainda não está cadastrado, será necessário cadastrá-lo como prospect antes de prosseguir</span>
                                <v-spacer />
                                <v-btn color="primary" dark small @click="dlgProspect = true">Cadastrar</v-btn>
                            </v-row>
                        </v-alert>
                        <v-divider />
                    </div>
                    <div v-else>
                        <v-row>
                            <v-col cols="2">
                                <v-text-field label="Código" :value="dlgConverter.dados.Codigo" dense readonly />
                            </v-col>
                            <v-col cols="1">
                                <v-text-field label="Loja" :value="dlgConverter.dados.Loja" dense readonly />
                            </v-col>
                            <v-col cols="3">
                                <v-text-field label="CNPJ" :value="dlgConverter.dados.cnpjEntrega" dense readonly v-mask="['##.###.###/####-##']" />
                            </v-col>
                            <v-col>
                                <v-text-field label="Nome" :value="dlgConverter.dados.Nome" dense readonly />
                            </v-col>
                        </v-row>
                    </div>
                    <div>
                        <v-row>
                            <v-col>
                                <v-data-table 
                                    dense
                                    :items="dlgConverter.dados.itens"
                                    :headers="dlgConverter.headers"
                                >
                                    <template v-slot:item.motivo="props">
                                        <v-edit-dialog
                                            :return-value.sync="dlgConverter.motivoSel"
                                            @open="dlgConverter.motivoSel = props.item.motivo"
                                            @save="props.item.motivo = dlgConverter.motivoSel"
                                            large
                                            persistent
                                            
                                        >
                                            {{ props.item.motivo }}
                                            <template v-slot:input>
                                                <span>Motivo de Não Atendimento</span>
                                                <v-select 
                                                    v-model="dlgConverter.motivoSel"
                                                    :items="lstMotivos"
                                                />
                                            </template>
                                        </v-edit-dialog>
                                    </template>
                                </v-data-table>
                            </v-col>
                        </v-row>
                    </div>
                </v-card-text>
                <v-card-actions class="justify-center pb-2">
                    <v-btn color="red" dark @click="cancelConverter">Cancelar</v-btn>
                    <v-btn color="green" dark @click="atender" :loading="dlgConverter.salvando">Confirmar</v-btn>
                    <v-btn color="orange" dark @click="dlgNaoAtender.show = true">Não Atender</v-btn>
                </v-card-actions>
            </v-card>
        </v-dialog>
        <v-dialog v-model="dlgNaoAtender.show" width="400px">
            <v-card>
                <v-toolbar color="primary" dark dense>
                    <v-toolbar-title>Indique o Motivo de Não Atendimento</v-toolbar-title>
                </v-toolbar>
                <v-card-text>
                    <v-form ref="formNaoAtender">
                        <v-select 
                            v-model="dlgNaoAtender.motivo"
                            label="Motivo"
                            :items="lstMotivos"
                        />
                    </v-form>
                </v-card-text>
                <v-card-actions class="justify-center pb-2">
                    <v-btn color="red" dark @click="dlgNaoAtender.show = false" >Cancelar</v-btn>
                    <v-btn color="green" dark @click="naoAtender" :loading="dlgNaoAtender.loading">Confirmar</v-btn>
                </v-card-actions>
            </v-card>
        </v-dialog>
        <v-dialog
            v-model="dlgProspect"
            max-width="1300"
            persistent>
                <form-prospect
                    @salvo="setProspect"
                    @cancelado="dlgProspect = false"
                    :cnpj="dlgConverter.dados.cnpjEntrega"
                />
        </v-dialog>
        <v-overlay :value="dlgConverter.loading">
            <v-progress-linear indeterminate :size="200" color="orange"></v-progress-linear>
            <p>Carregando...</p>
        </v-overlay>
        <v-snackbar dark :color="toast.color" v-model="toast.visible">{{ toast.mensagem }}</v-snackbar>
    </v-container>
</template>

<script>
import Service from "@/services/PharmalinkService";
import FormProspect from '@/components/Forms/FormProspect'
import {
    DxDataGrid,
    DxColumn,
    DxPaging,
    DxFilterRow,
    DxRemoteOperations,
    DxColumnChooser,
    DxScrolling
} from "devextreme-vue/data-grid";
import { DxCheckBox } from 'devextreme-vue/check-box';
import CustomStore from "devextreme/data/custom_store";

export default {
    name: "PedidosPharmalink",
    components: {
        DxDataGrid,
        DxColumn,
        DxPaging,
        DxFilterRow,
        DxRemoteOperations,
        DxColumnChooser,
        DxScrolling,
        FormProspect
    },
    data() {
        return {
            dataSource: null,
            filtroPublico: null,
            dlgProspect: false,
            dlgConverter: {
                show: false,
                dados: {},
                loading: false,
                salvando: false,
                headers: [
                    { text: "EAN", align: "start", sortable: false, value: "ean" },
                    { text: "Código", align: "start", sortable: false, value: "codigo" },
                    { text: "Descrição", align: "start", sortable: false, value: "descricao" },
                    { text: "Qtd. Pedida", align: "end", sortable: false, value: "quantidadePedida" },
                    { text: "Vlr. Bruto", align: "end", sortable: false, value: "valorBrutoUnit" },
                    { text: "Desc (%)", align: "end", sortable: false, value: "desconto" },
                    { text: "Vlr. Liquido", align: "end", sortable: false, value: "valorLiquidoUnit" },
                    { text: "Motivo", align: "end", sortable: false, value: "motivo" },
                ],
                motivoSel: null
            },
            dlgNaoAtender: {
                show: false,
                motivo: null,
                loading: false
            },
            toast: {
                visible: false,
                mensagem: '',
                color: 'success'
            },
            lstMotivos: [
                { value: '01', text: 'Problemas Cadastrais' },
                { value: '02', text: 'Falta de Limite de Crédito' },
                { value: '03', text: 'Não alcançou value mínimo' },
                { value: '04', text: 'Layout incorreto' },
                { value: '05', text: 'Produto não cadastrado / desativado / EAN incorreto' },
                { value: '06', text: 'Falta de estoque' },
                { value: '07', text: 'Estoque insuficiente' },
                { value: '08', text: 'Cliente sem alvará / vencido' },
                { value: '09', text: 'Cliente inválido' },
                { value: '10', text: 'Produto bloqueado' },
                { value: '11', text: 'Produto não cadastrado no projeto' },
                { value: '12', text: 'Pedido já enviado' },
                { value: '13', text: 'Cliente bloqueado' },
                { value: '51', text: 'Pedido não processado por horário ultrapassado' },
                { value: '83', text: 'CD Incorreto' }
            ],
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
                    onClick: this.refreshDataGrid.bind(this)
                }
            })
        },

        refreshDataGrid() {
            this.$refs['execucaoPedGrid'].instance.refresh();
        },

        filtrarClientes(e) {
            this.filtroPublico = e.value
            this.refreshDataGrid()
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

        openConverter(row) {
            this.dlgConverter.loading = true
            this.dlgConverter.dados = row.data
            Service.showPedido(this.dlgConverter.dados.id).then(resp => {
                this.dlgConverter.dados.itens = resp.data.dados.itens
                this.dlgConverter.show = true
            }).finally(() => {
                this.dlgConverter.loading = false
            })
        },

        cancelConverter() {
            this.dlgConverter.show = false
            this.dlgConverter.dados = {}
            this.refreshDataGrid()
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
                return Service.lista(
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
        },

        naoAtender() {
            this.dlgNaoAtender.loading = true
            Service.naoAtender(this.dlgConverter.dados.id, this.dlgNaoAtender.motivo).then(resp => {
                this.toast.mensagem = 'Não atendimento encaminhado!'
                this.toast.color = 'green'
                this.toast.show = true

                this.dlgNaoAtender.show = false;
                this.cancelConverter()
            }).catch(err => {
                console.log(err)
            }).finally(() => {
                this.dlgNaoAtender.loading = false 
            })
        },

        atender() {
            this.dlgConverter.salvando = true 
            Service.atender(this.dlgConverter.dados).then(resp => {
                this.toast.mensagem = 'Retorno encaminhado!'
                this.toast.color = 'green'
                this.toast.show = true

                this.dlgConverter.show = false;
                this.cancelConverter()
            }).catch(err => {
                console.warn(err)
            }).finally(() => {
                this.dlgConverter.salvando = false
            })
        },

        setProspect(event) {
            console.log(event)
            this.dlgConverter.dados.Codigo = event.US_COD
            this.dlgConverter.dados.Loja = event.US_LOJA
            this.dlgConverter.dados.Tipo = 'P'
            this.dlgConverter.dados.Nome = event.US_NOME
            this.dlgConverter.dados.recno = event.R_E_C_N_O_
            this.dlgProspect = false
        }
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


