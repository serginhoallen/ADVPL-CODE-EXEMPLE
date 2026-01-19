<template>
    <v-container fluid class="py-0 px-0">
        <v-card>
           <dx-data-grid
                ref="datagrid"
                :data-source="dataSource"
                :show-borders="true"
                :remote-operations="true"
                :allow-column-resizing="true"
                :repaint-changes-only="true"
                :word-wrap-enabled="true"
                :column-auto-width="true"
                :row-alternation-enabled="true"
                @toolbar-preparing="onToolbarPreparing($event)"
            >
                <dx-scrolling column-rendering-mode="virtual" mode="select"/>
                <dx-remote-operations :sorting="true" :paging="true" :filtering="true" :summary="true"/>
                <dx-filter-row :visible="true" />
                <dx-paging :page-size="30" />
                <dx-pager :show-page-size-selector="true" :allowed-page-sizes="[8, 30, 50]" />
                <dx-summary>
                    <dx-total-item
                        summaryType="count"
                        showInColumn="assunto"
                        alignment="left"
                        display-format="Total de Tarefas: {0}">   
                    </dx-total-item>
                </dx-summary>

                <dx-column caption="ID" data-field="id" data-type="number"  :allow-filtering="true" alignment="center" width="50" />
                <dx-column caption="Assunto" data-field="assunto" data-type="string" :allow-filtering="true" />
                <dx-column caption="Abertura" data-field="tarefa.data_ini" data-type="date" :allow-filtering="true" />
                <dx-column caption="Responsável" data-field="responsavel.nome" data-type="string" :allow-filtering="true" />
                <dx-column caption="Solicitante" data-field="tarefa.usuario.nome" data-type="string" :allow-filtering="true" :allow-sorting="false" />
                <dx-column caption="Setor" data-field="setor.valor" data-type="string" :allow-filtering="true"/>
                <dx-column caption="Prazo" data-field="prazo" data-type="date" :allow-filtering="true" />
                <dx-column caption="Equipe" data-field="equipe.valor" data-type="string" :allow-filtering="true" />
                <dx-column caption="Prioridade" data-field="prioridade.valor" data-type="string" :allow-filtering="true" width="60"/>
                <dx-column caption="Grau" data-field="grau_prioridade" data-type="number" :allow-filtering="true" alignment="center" width="80" />
                <dx-column caption="Origem" data-field="origem.valor" data-type="string" :allow-filtering="true" />
                <dx-column caption="Natureza" data-field="natureza.valor" data-type="string" :allow-filtering="true" />
                <dx-column caption="Status" data-field="status.valor" data-type="string" :allow-filtering="true" />
                <dx-column caption="Ações" data-field="id" data-type="number" cell-template="acoes" alignment="center" :allow-filtering="false" /> 

                <template #acoes="{ data }">
                    <v-flex>
                        <v-btn icon x-small :disabled="data.data.idstatus == idfinalizado || (!$store.getters.isAdmin && !$store.getters.isGestor)">
                            <v-icon color="secondary" @click="openEdit(data.data)">mdi-pencil</v-icon>   
                        </v-btn>
                        <v-btn icon x-small :disabled="data.data.idstatus == idfinalizado || !$store.getters.isAdmin">
                            <v-icon color="green" @click="openFinish(data.data)" :disabled="!data.data.idresponsavel">mdi-sticker-check</v-icon>   
                        </v-btn>
                        <v-btn icon x-small>
                            <v-icon color="black" @click="openUploadArq(data.data)" :disabled="!$store.getters.isAdmin">mdi-file-certificate-outline</v-icon>   
                        </v-btn>
                        <v-btn icon x-small>
                            <v-icon color="blue" @click="openInteracao(data.data)">mdi-clipboard-plus</v-icon>   
                        </v-btn>
                        <v-btn icon x-small>
                            <v-icon color="red" @click="openCancelamento(data.data)" :disabled="data.data.idstatus == idfinalizado || !$store.getters.isAdmin">mdi-close</v-icon>   
                        </v-btn>
                    </v-flex>
                </template>
            </dx-data-grid>
        </v-card>
        <v-dialog v-model="dlgCadastro" persistent width="960px">
            <form-tarefa @handle-cancel="dlgCadastro = false" :idtarefa="objTarefa.id" :dados="objTarefa" @handle-save="afterSave"/>
        </v-dialog>
        <v-dialog v-model="dlgFinalizacao" persistent width="500px">
            <form-finalizacao-tarefa @handle-cancel="dlgFinalizacao = false" @handle-finish="afterFinish" :dados="objTarefa"/>
        </v-dialog>
        <v-dialog v-model="dlgArquivos" max-width="700px">
            <v-card>
                <v-toolbar scrollable color="secondary" dark dense>
                    <v-toolbar-title>Arquivos em anexo</v-toolbar-title>
                    <v-spacer></v-spacer>
                    <v-btn dark icon @click="dlgArquivos = false; arquivos = []; uploadId = null" small>
                        <v-icon>mdi-close</v-icon>
                    </v-btn>
                </v-toolbar>
                <v-card-text>
                    <v-simple-table dense>
                        <template v-slot:default>
                            <thead>
                            <tr>
                                <th class="text-left">Nome</th>
                                <th class="text-left">Baixar</th>
                                <th class="text-center">Ações</th>
                            </tr>
                            </thead>
                            <tbody>
                                <tr v-for="item in arquivos" :key="item.id">
                                    <td>{{ item.name }}</td>
                                    <td><v-btn icon :href="item.url" target="_blank" small><v-icon>mdi-file-download</v-icon></v-btn></td>
                                    <td class="text-center"><v-btn icon small @click="idConfirm = item.id; dlgConfirm = true"><v-icon color="red">mdi-trash-can-outline</v-icon></v-btn></td>
                                </tr>
                            </tbody>
                        </template>
                    </v-simple-table>
                    <v-divider />
                    <file-drag-drop flat dense v-model="uploadArquivos" @input="anexarArquivos"/>
                    <confirm-dialog v-model="dlgConfirm" @result="$event ? deleteAnexo() : null">
                        <h2>Confirma exclusão de anexo?</h2>
                    </confirm-dialog> 
                </v-card-text>
            </v-card>
        </v-dialog>
        <dlg-interacao-tarefa :idtarefa="idtarefaInteracao" v-model="dlgInteracao" timeline :can-interact="$store.getters.isAdmin" show-effort show-date-time/>
        <v-dialog v-model="dlgConfirmCanc" persistent width="500px">
            <form-finalizacao-tarefa @handle-cancel="dlgConfirmCanc = false" @handle-finish="afterFinish" :dados="objTarefa" :cancelamento="true" />
        </v-dialog> 
    </v-container>
</template>

<script>
import CustomStore from "devextreme/data/custom_store";
import { DxDataGrid, DxColumn, DxPaging, DxPager, DxFilterRow, DxRemoteOperations, DxScrolling, DxSummary, DxTotalItem } from "devextreme-vue/data-grid";

import Service from '@/services/TarefaService'
import FormTarefa from '@/components/Forms/FormTarefa'
import FormFinalizacaoTarefa from '@/components/Forms/FormFinalizacaoTarefa';
import FileDragDrop from '../../../components/FileDragDrop.vue';
import ConfirmDialog from '../../../components/Shared/ConfirmDialog.vue';
import DlgInteracaoTarefa from '../../../components/DlgInteracaoTarefa.vue';

export default {
    name: 'GerenciadorDemandas',

    components: {
        DxDataGrid,
        DxColumn,
        DxPaging,
        DxPager,
        DxFilterRow,
        DxRemoteOperations,
        DxScrolling,
        DxSummary,
        DxTotalItem,
        FormTarefa,
        FormFinalizacaoTarefa,
        FileDragDrop,
        ConfirmDialog,
        DlgInteracaoTarefa
    },

    data: () => {
        return {
            dataSource: null,
            dlgCadastro: false,
            dlgFinalizacao: false,
            objTarefa: {},
            idfinalizado: null,
            dlgArquivos: false,
            arquivos: [],
            uploadArquivos: [],
            uploadId: null,
            dlgConfirm: false,
            idConfirm: null,
            idtarefaInteracao: null,
            dlgInteracao: false,
            apenasAbertas: false,
            apenasSetor: false,
            apenasMinhas: true,
            apenasSemResponsavel: false,
            apenasDesenv: false,
            dlgConfirmCanc: false
        }
    },

    beforeMount() {
        this.dataSource = new CustomStore({
            load: this.loadData
        })
        this.idfinalizado =  this.$store.state.parametros.filter(i => i.parametro == 'idstatus_tarefati_finalizada')[0].valor
    },

    methods: {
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
                return Service.getTarefasTI(
                    loadOptions.skip / loadOptions.take + 1,
                    loadOptions.take,
                    JSON.stringify(loadOptions.filter),
                    order,
                    this.apenasAbertas,
                    this.apenasSetor,
                    this.apenasMinhas,
                    this.apenasSemResponsavel,
                    false,
                    this.apenasDesenv
                ).then(resp => {
                    return {
                        data: resp.data.dados.data,
                        totalCount: semapaginacao
                            ? resp.data.dados.length
                            : resp.data.dados.total,
                        summary: [resp.data.dados.total]
                    };
                });
            } catch (error) {
                throw new Error(error);
            }
        },

        onToolbarPreparing(e) {
            e.toolbarOptions.items.push({
                location: 'before',
                widget: 'dxCheckBox',
                options: {
                    width: 120,
                    text: 'Tarefas abertas',
                    onValueChanged: this.filtrarAbertas.bind(this)
                }
            }),
            e.toolbarOptions.items.push({
                location: 'after',
                widget: 'dxButton',
                options: {
                    icon: 'refresh',
                    onClick: this.refreshDataGrid.bind(this)
                }
            })

            if (this.$store.getters.isGestor || this.$store.getters.isAdmin) {
                e.toolbarOptions.items.push({
                    location: 'before',
                    widget: 'dxCheckBox',
                    options: {
                        width: 120,
                        text: 'Apenas Minhas',
                        value: true,
                        onValueChanged: this.filtrarMinhas.bind(this)
                    }
                })
            }

            if (this.$store.getters.isGestor) {
                e.toolbarOptions.items.push({
                    location: 'before',
                    widget: 'dxCheckBox',
                    options: {
                        width: 120,
                        text: 'Apenas Setor',
                        onValueChanged: this.filtrarSetor.bind(this)
                    }
                })
            }

            if (this.$store.getters.isAdmin) {
                e.toolbarOptions.items.push({
                    location: 'after',
                    widget: 'dxButton',
                    options: {
                        icon: 'plus',
                        text: 'Nova Tarefa',
                        type: 'success',
                        stylingMode: 'contained',
                        onClick: this.openNovaTarefa.bind(this)
                    }
                })
                e.toolbarOptions.items.push({
                    location: 'before',
                    widget: 'dxCheckBox',
                    options: {
                        width: 135,
                        text: 'Sem Responsável',
                        onValueChanged: this.filtrarSemResponsavel.bind(this)
                    }
                })
                e.toolbarOptions.items.push({
                    location: 'before',
                    widget: 'dxCheckBox',
                    options: {
                        width: 140,
                        text: 'Desenvolvimento',
                        onValueChanged: this.filtraDesenv.bind(this)
                    }
                })
            }
        },

        filtraDesenv(e) {
            this.apenasDesenv = e.value 
            this.refreshDataGrid()
        },

        filtrarMinhas(e) {
            this.apenasMinhas = e.value
            this.refreshDataGrid()
        },

        filtrarSetor(e) {
            this.apenasSetor = e.value
            this.refreshDataGrid()
        },

        filtrarAbertas(e) {
            this.apenasAbertas = e.value 
            this.refreshDataGrid()
        }, 

        filtrarSemResponsavel(e) {
            this.apenasSemResponsavel = e.value 
            this.refreshDataGrid()
        }, 

        refreshDataGrid() {
            this.$refs['datagrid'].instance.refresh();
        },

        openNovaTarefa() {
            this.objTarefa = {}
            this.dlgCadastro = true
        },

        openEdit(data) {
           this.objTarefa = {
               ...data,
               descricao: data.tarefa.descricao,
               idresponsavel: Number(data.idresponsavel),
               idequipe: Number(data.idequipe),
               idcategoria: Number(data.idcategoria),
               idsubcategoria: Number(data.idsubcategoria),
               idorigem: Number(data.idorigem),
               idstatus: Number(data.idstatus),
               idnatureza: Number(data.idnatureza),
               idprioridade: Number(data.idprioridade),
               idusuario: Number(data.tarefa.idusuario),
               idsetor: Number(data.idsetor)
           }
           console.log
           this.dlgCadastro = true
        },

        openFinish(data) {
           this.objTarefa = data 
           this.dlgFinalizacao = true
        },

        openUploadArq(data) {
            this.arquivos = data.arquivos
            this.uploadId = data.id
            this.dlgArquivos = true
        },

        afterSave() {
            this.dlgCadastro = false; 
            this.refreshDataGrid(); 
            this.objTarefa = {}
        },

        afterFinish() {
            this.dlgFinalizacao = false; 
            this.dlgConfirmCanc = false; 
            this.refreshDataGrid(); 
            this.objTarefa = {}
        },

        anexarArquivos() {
            if (this.uploadArquivos.length == 0) return
            Service.anexarArquivos({
                arquivos: this.uploadArquivos,
                idtarefa: this.uploadId 
            }).then(res => {
                this.arquivos.push(...res.data.dados)
                this.uploadArquivos = []
                this.refreshDataGrid()
            })
        },

        deleteAnexo() {
            Service.delAnexo(this.idConfirm).then(res => { 
                let i = this.arquivos.filter(i => i.id == this.idConfirm)
                this.arquivos.splice(this.arquivos.indexOf(i), 1)
                this.idConfirm = null 
                this.dlgConfirm = false
                this.refreshDataGrid()
            })
        },

        openInteracao(data) {
            this.idtarefaInteracao = data.idtarefa
            this.dlgInteracao = true
        },

        openCancelamento(data) {
            this.objTarefa = data 
            this.dlgConfirmCanc = true
        }
    }
}
</script>