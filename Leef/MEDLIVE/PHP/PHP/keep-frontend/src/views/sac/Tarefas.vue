<template>    
    <v-container id="container" fluid>
        <v-card shaped class="pt-4">   
             <v-toolbar flat dense>
                <span class="headline">Tarefas</span>
                <v-spacer></v-spacer>   
                <v-autocomplete 
                    label="Motivo Enc." 
                    v-model="filtros.tipo" 
                    item-text="valor" 
                    item-value="id" 
                    :items="tipos" 
                    multiple
                    hide-selected
                    clearable
                    small-chips
                    @change="buscaTarefas" 
                    dense
                    style="max-width:250px"
                    class="mr-3" 
                />
                <v-autocomplete 
                    label="Setor" 
                    v-model="filtros.setor" 
                    item-text="valor" 
                    item-value="id" 
                    :items="setores" 
                    clearable
                    small-chips
                    @change="buscaTarefas" 
                    dense
                    style="max-width:250px"
                    class="mr-3" 
                />                         
                <v-text-field
                    clearable
                    dense
                    v-model="tarefas.search"
                    append-icon="mdi-magnify"
                    style="max-width:250px"
                    label="Buscar Tarefas"                                        
                    class="search mr-6"
                />  
            </v-toolbar>   
            <v-container fluid>                            
                <v-row>                                                                                       
                    <v-col>
                        <v-data-table
                            dense
                            no-data-text="Não existem tarefas."
                            :loading="tarefas.loading"
                            :headers="tarefas.headers"
                            :items="tarefas.dados"
                            :search="tarefas.search">
                            <template v-slot:[`item.data_ini`]="{ item }">
                                <span>{{ moment(item.data_ini).format('DD/MM/YYYY HH:mm:ss') }}</span>
                            </template>
                            <template v-slot:[`item.data_fim`]="{ item }">
                                <v-span v-if="item.data_fim">{{ moment(item.data_fim).format('DD/MM/YYYY HH:mm:ss') }}</v-span>
                            </template>
                            <template v-slot:[`item.actions`]="{ item }">
                                <v-btn icon small @click="openTimeline(item)">
                                    <v-icon color="orange">mdi-timeline-text</v-icon>
                                </v-btn>
                                <v-btn icon small @click.stop="concluir(item)" v-if="$can('sac_encerrartarefa')">
                                    <v-icon color="success">mdi-check</v-icon>
                                </v-btn>
                                <v-btn icon small target="_blank" :to="{ name: 'Editar SAC', params: { id: item.idorigem }, }">
                                    <v-icon color="blue">mdi-pencil</v-icon>
                                </v-btn>
                            </template>
                        </v-data-table>
                    </v-col>
                </v-row>   
            </v-container>                    
        </v-card> 
        <v-dialog
            v-model="timeline.ativo"
            max-width="70%"
            content-class="scroll"
            class="scroll"
        >
            <v-card>
                <v-toolbar color="primary">
                    <span class="headline white--text">Interações</span>
                    <v-spacer></v-spacer>
                    <v-btn icon @click="timeline.ativo = false"
                        ><v-icon color="white">mdi-close</v-icon></v-btn
                    >
                </v-toolbar>
                <div style="display: flex; justify-content: center">
                    <v-timeline dense>
                        <v-timeline-item
                            color="accent"
                            v-for="(interacao, key) in timeline.dados.interacoes"
                            :key="key"
                        >
                            <template v-slot:icon>
                                <v-avatar v-if="timeline.dados.usuario.foto != ''">
                                    <img :src="timeline.dados.usuario.foto" />
                                </v-avatar>
                            </template>
                            <v-card dense>
                                <v-card-title>{{ interacao.descricao }}</v-card-title>
                                <v-card-text>{{
                                    timeline.dados.usuario.nome
                                }}</v-card-text>
                                <v-card-actions>
                                    {{ moment(interacao.updated_at).format('DD/MM/YYYY HH:mm:ss') }}</v-card-actions>
                            </v-card>
                        </v-timeline-item>
                    </v-timeline>
                </div>
            </v-card>
        </v-dialog>                  
    </v-container>                      
</template>

<script>
import Service from '@/services/TarefaService'
import Helpers from '@/services/HelpersService'
import moment from 'moment'
import notify from "devextreme/ui/notify.js";
import Permissoes from "@/mixins/Permissoes";

export default {
    name: 'TarefasSAC',

    mixins: [Permissoes],

    data() {
        return {      
            moment: null,  
            timeline: {
                ativo: false,
                dados: {},
            },
            filtros: {
                status: null,
                setor: [],
                tipo: []
            },
            todasTarefas: [],
            tarefas: {
                dados: [],
                search: "",
                loading: false,
                headers: [
                    { text:'Tarefa', value:'idtarefa', sortable: true, align:"left"  },
                    { text:'SAC', value:'idorigem', sortable: true, align:"left"  },
                    { text:'Usuário', value:'usuario.nome', sortable: true, align:"start"  },
                    { text:'Motivo', value:'motivo.valor', sortable: true },
                    { text:'Setor', value:'usuario.setor.valor', sortable: true, align:"start" },
                    { text:'Descrição', value:'descricao', sortable: true },
                    { text:'Abertura', value:'data_ini', sortable: true },
                    { text:'Ações', value:'actions', sortable: false, align:'center', width: '125px' }                
                ]
            },
            showReabertura: false,
            confirmSac: {},
            tipos: [],
            setores: []
        }
    },
    mounted() {      
        this.moment = moment
        this.buscaTarefas()
        this.buscaCombos()  
    },
    methods:{
        buscaTarefas(){
            this.tarefas.loading = true
            Service.getTarefas(null, true, false, 'SAC', this.filtros.setor, true, this.filtros.tipo).then(res=>{
                this.tarefas.dados = res.data.dados
                this.todasTarefas = res.data.dados
            }).finally(() => {
                this.tarefas.loading = false
            })   
        },

        openTimeline(item) {
            this.timeline.ativo = true;
            this.timeline.dados = item;
        },

        buscaCombos() {
            Helpers.getTabGenerica('T6').then(res => {
                this.tipos = res.data.dados
            })
            Helpers.getTabGenerica('T15').then(res => {
                this.setores = res.data.dados
            })
        },
        concluir(tarefa) {
            if (confirm("Deseja realmente concluir esta tarefa?")) {
                this.tarefas.loading = true
                Service.concluirTarefa(tarefa.idtarefa).then((res) => {
                    notify({
                        message: "Tarefa concluída com sucesso!",
                        position: { at: "center", my: "center" },
                    }, "success", 5000);

                    let index = this.tarefas.dados.findIndex(i => i.idtarefa = tarefa.idtarefa)
                    this.tarefas.dados.splice(index, 1)
                }).finally(() => {
                    this.tarefas.loading = false
                }) 
            }
        }
    }
}
</script>

<style scoped>  
    .listaClientes .v-data-table >>> tr:hover{
        cursor: pointer
    }        
</style>

<style>
    .t-label{
        opacity: 70%;
        font-size: 12px
    }
    .t-text {
        font-size:17px
    }
</style>