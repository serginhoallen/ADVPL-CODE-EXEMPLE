<template>
    <v-container fluid class="cont">
        <dx-data-grid
            ref="grid"
            :data-source="dataSource"
            :show-borders="true"
            :allow-column-resizing="true"
            :allow-column-reordering="true"
            :repaint-changes-only="true"
            :word-wrap-enabled="true"
            :column-auto-width="true"
            :remote-operations="true"
            :hoverStateEnabled="true"
            @toolbar-preparing="onToolbarPreparing($event)"
        >
            <dx-column-chooser :enabled="true"/>
            <dx-scrolling column-rendering-mode="virtual" mode="select"/>
            <dx-remote-operations :sorting="true" :paging="true" :filtering="true" />
            <dx-filter-row :visible="true" />
            <dx-paging :page-size="30" />
            <dx-column
                caption="Protocolo"
                data-type="string"
                data-field="idsac"
                :allow-header-filtering="true"
                :allow-filtering="true"
                alignment="center"
            />
            <dx-column
                caption="Cód Cliente"
                data-type="string"
                :allow-sorting="false"
                data-field="cliente.A1_COD"
                :allow-header-filtering="true"
                :allow-filtering="true"
            />
            <dx-column
                caption="Nome"
                :allow-sorting="false"
                data-type="string"
                data-field="cliente.A1_NOME"
                :allow-header-filtering="true"
                :allow-filtering="true"
            />
            <dx-column
                caption="Descrição"
                :allow-sorting="false"
                data-type="string"
                data-field="labels.descricao"
                :allow-header-filtering="true"
                :allow-filtering="true"
            />
           <dx-column
                caption="Motivo"
                :allow-sorting="false"
                data-type="string"
                data-field="labels.motivo"
                :allow-header-filtering="true"
                :allow-filtering="true"
                :visible="false"
            />
           <dx-column
                caption="Origem"
                data-type="string"
                :allow-sorting="false"
                data-field="labels.origem"
                :allow-header-filtering="true"
                :allow-filtering="true"
                :visible="false"
            />
            <dx-column
                caption="Abertura"
                data-type="date"
                data-field="created_at"
                :allow-header-filtering="true"
                :allow-filtering="true"
            />
            <dx-column
                caption="Encerramento"
                data-type="date"
                data-field="data_encerramento"
                :allow-header-filtering="true"
                :allow-filtering="true"
            />
            <dx-column
                caption="NF Origem"
                data-type="string"
                :allow-sorting="false"
                data-field="notasfiscais"
                :allow-header-filtering="true"
                :allow-filtering="true"
            />
            <dx-column
                caption="NF Devolução"
                data-type="string"
                :allow-sorting="false"
                data-field="nf_devolucao"
                :allow-header-filtering="true"
                :allow-filtering="true"
            />
            <dx-column
                caption="Usuário"
                data-type="string"
                data-field="usuario.nome"
                :allow-sorting="false"
                :allow-header-filtering="true"
                :allow-filtering="true"
            />
            <!-- <dx-column
                caption="Setor"
                data-type="string"
                data-field="usuario.setor"
                :allow-sorting="false"
                :allow-header-filtering="true"
                :allow-filtering="true"
            /> -->
            <dx-column
                caption="Contato"
                data-type="string"
                data-field="contato.U5_CONTAT"
                :allow-header-filtering="true"
                :allow-sorting="false"
                :allow-filtering="true"
                :visible="false"
            />
            <dx-column
                caption="Status"
                data-type="string"
                data-field="status"
                cell-template="status"
                :allow-header-filtering="true"
                :allow-filtering="true"
            />
            <dx-column
                caption="Ações"
                data-field="R_E_C_N_O_"
                :allow-header-filtering="false"
                :allow-filtering="false"
                :width="140"
                alignment="center"
                cell-template="acoes"
            />
            <template #acoes="{data}">
                <div class="d-flex justify-center">
                    <v-btn icon x-small :to="{name: 'Editar SAC', params:{id:data.data.idsac}}">
                        <v-icon color="blue">mdi-pencil</v-icon>
                    </v-btn>
                    <v-btn icon x-small @click="abrirInteracoes(data.data)">
                        <v-icon color="purple">mdi-account-convert</v-icon>
                    </v-btn>
                </div>
            </template>
            <template #status="{data}">
                <div :style="corStatus(data.data.status)" class="d-flex">
                    {{data.text}}
                </div>
            </template>
            <dx-pager :show-page-size-selector="true" :allowed-page-sizes="[10, 30, 50]" />
        </dx-data-grid>
        <v-dialog v-model="popup" max-width="900px">
            <v-card>
                <v-card-title style="background-color:#224c62">
                     <span class="headline white--text">Interações</span>
                     <v-spacer></v-spacer>
                     <v-btn icon @click="popup = false">
                        <v-icon color="white">mdi-close</v-icon>
                    </v-btn>
                </v-card-title>
                <div class="scroll" style="margin-left:10px;max-height:400px;overflow-y:auto; overflow-x:hidden">
                    <v-row dense class="mt-8" v-for="(int,i) in interacoes" :key="i">
                        <v-col>
                            <div class="comentario">
                                <v-avatar color="secondary" style="border:groove 1px">
                                    <img :src="int.usuario.foto" v-if="int.usuario.foto != null">
                                    <v-icon color="white" v-else>mdi-account</v-icon>
                                </v-avatar>
                                <div class="dialogbox">
                                    <div class="body">
                                        <div class="userinfo">
                                            <span class="mr-2">{{new Date(int.created_at).toLocaleString()}}</span>-
                                            <span class="ml-2"> {{int.usuario.nome}}</span>
                                        </div>
                                        <span class="tip"></span>
                                        <div class="message">
                                            <span>{{int.descricao}}</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </v-col>
                    </v-row>
                </div>
            </v-card>
        </v-dialog>
    </v-container>
</template>

<script>
import Service from "@/services/SacService";
import CustomStore from "devextreme/data/custom_store";
import { DxDataGrid, DxColumn, DxScrolling, DxRemoteOperations, DxFilterRow, DxPaging, DxPager, DxColumnChooser } from "devextreme-vue/data-grid";

export default {
   name: 'ListaSac',
   components: {
       DxDataGrid,
       DxColumn,
       DxScrolling,
       DxRemoteOperations,
       DxFilterRow,
       DxPaging,
       DxPager,
       DxColumnChooser
   },
   data() {
        return {
            dataSource: null,
            showFilterRow: true,
            filtros: {
                status: []
            },
            interacoes: [],
            popup: false,

        };
    },
    methods: {
        corStatus(status){
            let cor = 'color:red'
            switch (status){
                case 'Encerrado':
                    cor = "color:green"
                break;
                case 'Aguardando Tarefa':
                    cor = "color:#e67402"
                break;
                case 'Aguardando Encerramento':
                    cor = "color:blue"
                break;
            }
            return cor
        },
        onToolbarPreparing(e) {
            e.height = 300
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
                widget: 'dxTagBox',
                options: {
                    width: 330,
                    maxDisplayedTags:2,
                    items: [{ value: 'Novo', text: 'Novo'}, { value: 'Aguardando Tarefa', text: 'Aguardando Tarefa' }, { value: 'Aguardando Encerramento', text: 'Aguardando Encerramento' }, { value: 'Encerrado', text: 'Encerrado' }],
                    displayExpr: 'text',
                    valueExpr: 'value',
                    placeholder:'Filtrar Status',
                    onValueChanged: this.filtraStatus.bind(this)
                }
            })
        },
        abrirInteracoes(dados){
            this.interacoes = dados.interacoes
            this.popup = true

        },
        filtraStatus(e){
            this.filtros.status = e.value
            this.refreshDataGrid()
        },
        refreshDataGrid(){
            this.$refs['grid'].instance.refresh()
        },
        loadData(loadOptions){
            let order;
            let semapaginacao = loadOptions.dataField !== undefined || loadOptions.isLoadingAll;
            if (loadOptions.sort) {
                order = loadOptions.sort[0].selector;
                if (loadOptions.sort[0].desc) {
                    order += "|desc";
                }
            }
            try {
                return Service.listaGrid(
                    loadOptions.skip / loadOptions.take + 1,
                    loadOptions.take,
                    JSON.stringify(loadOptions.filter),
                    order,
                    this.filtros.status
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
    },
    mounted(){
        this.dataSource = new CustomStore({
            load: this.loadData
        })
    },
}
</script>

<style>
    .cont .dx-datagrid-rowsview .dx-row > td, .dx-datagrid-rowsview .dx-row > tr > td {
        background-color: white;
    }
    .cont .dx-datagrid-rowsview .dx-row:hover > td{
        background-color: rgb(228, 224, 224);
    }
</style>

<style scoped>
    .comentario {
        display:flex
    }
    .tip {
        width: 0px;
        height: 0px;
        position: absolute;
        background: transparent;
        border: 10px solid #1d4957;
        top: 10px;
        left: -22px;
        border-top-color: transparent;
        border-left-color: transparent;
        border-bottom-color: transparent;
    }
    .dialogbox {
        max-width:94%;
        min-width:35%;
        margin-left:20px;
    }
    .dialogbox .body {
        position: relative;
        height: auto;
        padding: 8px;
        background-color: #eeeeee;
        border-radius: 3px;
        border: 3px solid #1d4957;
    }
    .message {
        min-height: 40px;
        font-size: 14px;
        text-align:justify;
    }

</style>
