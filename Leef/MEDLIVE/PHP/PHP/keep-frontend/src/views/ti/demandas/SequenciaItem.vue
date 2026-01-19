<template>
    <div>
        <v-card class="my-2" height="85px">
            <v-card-text class="d-flex px-0">
            
                <div class="justify-center align-center text-center d-flex" style="width: 50px">
                    <h1>{{Number(tarefa.sequencia)}}</h1>
                </div>
                
                <v-divider vertical />

                <div class="justify-center align-center text-center" style="width: 150px">
                    <v-avatar color="secondary" class="mx-2" size="40">
                        <img :src="tarefa.tarefa.usuario.foto" v-if="tarefa.tarefa.usuario.foto != null">
                        <v-icon color="white" v-else>mdi-account</v-icon>
                    </v-avatar>
                    <h4>{{ tarefa.tarefa.usuario.nome }} </h4>
                </div>
                
                <v-divider vertical />

                <v-flex class="centro">
                    <v-row>
                        <v-col>
                            <h3 class="text-center"><v-btn outlined small @click="dlgDet = true">{{ tarefa.id }}</v-btn></h3>
                            <h4 class="text-center legenda">Tarefa</h4>
                        </v-col>
                        <v-col>
                            <h3 class="text-center">{{ tarefa.prioridade ? tarefa.prioridade.valor : '' }}</h3>
                            <h4 class="text-center legenda">Prioridade</h4>
                        </v-col>
                        <v-col>
                            <h3 class="text-center">{{ tarefa.grau_prioridade || 0 }}</h3>
                            <h4 class="text-center legenda">Grau</h4>
                        </v-col>
                        <v-col>
                            <h3 class="text-center">{{ tarefa.status ? tarefa.status.valor : '' }}</h3>
                            <h4 class="text-center legenda">Status</h4>
                        </v-col>
                        <v-col>
                            <h3 class="text-center">{{ tarefa.equipe ? tarefa.equipe.valor : '' }}</h3>
                            <h4 class="text-center legenda">Equipe</h4>
                        </v-col>
                        <v-col>
                            <h3 class="text-center">{{ tarefa.natureza ? tarefa.natureza.valor : '' }}</h3>
                            <h4 class="text-center legenda">Natureza</h4>
                        </v-col>
                        <v-col>
                            <h3 class="text-center">{{ formataData(tarefa.prazo)}}</h3>
                            <h4 class="text-center legenda">Prazo</h4>
                        </v-col>
                        <v-col cols="5">
                            <h3 class="text-center">{{ tarefa.assunto }}</h3>
                            <h4 class="text-center legenda">Assunto</h4>
                        </v-col>
                    </v-row>
                </v-flex>

                <v-divider vertical />
                <div class="justify-center align-center text-center" style="width: 150px">
                    <v-avatar color="secondary" class="mx-2" size="40">
                        <img :src="tarefa.responsavel.foto" v-if="tarefa.responsavel.foto != null">
                        <v-icon color="white" v-else>mdi-account</v-icon>
                    </v-avatar>
                    <h4>{{ tarefa.responsavel.nome }} </h4>

                    <v-btn v-if="$can('ti_ordenardemandas')" fab bottom right absolute small icon class="finish" color="green" @click="dlgFinalizacao = true"><v-icon>mdi-flag-checkered</v-icon></v-btn>
                    <v-btn v-if="$can('ti_ordenardemandas') && executando" fab top right absolute small icon class="play" color="orange" @click="dlgInteracao = true" :loading="loadPause"><v-icon>mdi-pause</v-icon></v-btn>
                    <v-btn v-if="$can('ti_ordenardemandas') && !executando" fab top right absolute small icon class="play" color="blue" @click="executar" :loading="loadExec"><v-icon>mdi-play</v-icon></v-btn>
                </div>
            </v-card-text>
        </v-card>
        <v-dialog v-model="dlgFinalizacao" persistent width="500px">
            <form-finalizacao-tarefa @handle-cancel="dlgFinalizacao = false" @handle-finish="finalizar" :dados="tarefa"/>
        </v-dialog>
        <dlg-interacao-tarefa v-model="dlgInteracao" :idtarefa="tarefa.id" @result="parar" return-interact show-effort/>
        <v-dialog v-model="dlgDet">
            <v-card>
                <v-toolbar dense color="secondary" dark>
                    <v-toolbar-title>
                        <span>Detalhes</span>
                    </v-toolbar-title>
                </v-toolbar>
                <v-card-text>
                    <v-row>
                        <v-col class="pt-2">
                            <v-text-field readonly v-model="tarefa.assunto" dense label="Assunto" />
                        </v-col>
                         <v-col class="pt-2">
                            <v-text-field readonly v-model="tarefa.responsavel.nome" dense label="Assunto" />
                        </v-col>
                        <v-col class="pt-2">
                            <v-text-field readonly v-model="tarefa.status.valor" dense label="Status" />
                        </v-col>
                    </v-row>
                    <v-row>
                        <v-col>
                            <v-textarea v-model="tarefa.tarefa.descricao" label="Relato" dense rows="2" readonly />
                        </v-col>
                    </v-row>
                </v-card-text>
                <v-card-actions class="py-2 justify-center">
                    <v-btn color="primary" @click="dlgInterac = true">Ver Interações</v-btn>
                    <v-btn color="error" @click="dlgDet = false">Fechar</v-btn>
                </v-card-actions>
            </v-card>
            <dlg-interacao-tarefa :can-interact="false" :timeline="true" :idtarefa="tarefa.id" v-model="dlgInterac"/>
        </v-dialog>
    </div>
</template>

<script>
import moment from 'moment'

import Service from '@/services/TarefaService'
import FormFinalizacaoTarefa from '../../../components/Forms/FormFinalizacaoTarefa.vue'
import DlgInteracaoTarefa from '../../../components/DlgInteracaoTarefa.vue'
import Permissoes from '@/mixins/Permissoes'

export default {
    components: { FormFinalizacaoTarefa, DlgInteracaoTarefa },

    mixins: [
        Permissoes
    ],

    name: 'SequenciaItem',

    props: {
        tarefa: { default: {} }
    },

    data: () => {
        return {
            dlgFinalizacao: false,
            dlgInteracao: false,
            loadExec: false,
            loadPause: false,
            dlgDet: false,
            dlgInterac: false
        }
    },

    methods: {
        formataData(data) {
            if (data) {
                return moment(data).format('DD/MM/YYYY')
            } else {
                return 'S/ Prazo'
            }
        }, 

        parar(event) {
            if (event) {
                this.loadPause = true
                Service.pararTarefa(this.tarefa.id, event.interacao, event.esforco).then(res => {
                    this.tarefa.idstatus = res.data.dados.idstatus
                }).finally(() => {
                    this.loadPause = false
                })
            }
        }, 

        executar() {
            this.loadExec = true
            Service.iniciarTarefa(this.tarefa.id).then(res => {
                this.tarefa.idstatus = res.data.dados.idstatus
            }).finally(() => {
                this.loadExec = false
            })
        }, 

        finalizar() {
            this.$destroy();
            // remove the element from the DOM
            this.$el.parentNode.removeChild(this.$el);
        }, 
    },

    computed: {
        executando: function() {
            let p = this.$store.state.parametros.filter(i => i.parametro == 'idstatus_tarefati_executando')
            if (p.length > 0) {
                return p[0].valor == this.tarefa.idstatus
            } else {
                return false
            }
        },

        tarefaCalc: function() {
            return {
                ...this.tarefa,
                descricao: this.tarefa.tarefa.descricao,
                idresponsavel: Number(this.tarefa.idresponsavel),
                idequipe: Number(this.tarefa.idequipe),
                idcategoria: Number(this.tarefa.idcategoria),
                idsubcategoria: Number(this.tarefa.idsubcategoria),
                idorigem: Number(this.tarefa.idorigem),
                idstatus: Number(this.tarefa.idstatus),
                idnatureza: Number(this.tarefa.idnatureza),
                idprioridade: Number(this.tarefa.idprioridade),
                idusuario: Number(this.tarefa.tarefa.idusuario),
                idsetor: Number(this.tarefa.idsetor)
            }
        }
    }
}
</script>

<style scoped>
    .centro {
        display: flex;
        flex-direction: row; 
    }

    .legenda {
        color: lightgray;
    }

    .play {
        top: 0px !important;
        right: 0px !important;
    }

    .finish {
        bottom: 0px !important;
        right: 0px !important;
    }
</style>