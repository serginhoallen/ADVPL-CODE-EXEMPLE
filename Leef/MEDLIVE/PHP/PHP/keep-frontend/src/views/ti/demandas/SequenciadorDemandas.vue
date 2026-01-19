<template>
    <v-container fluid>
        <!-- Filtros -->
        <v-card shaped>
            <v-card-title>Filtros</v-card-title>
            <v-card-text>
                <v-row>
                    <v-col>
                        <v-autocomplete 
                            label="Solicitante"
                            :items="solicitantes"
                            item-text="nome"
                            item-value="id"
                            dense
                            clearable
                            multiple
                            @input="applyFilter"
                            v-model="filtro.solicitante"
                        />
                    </v-col>
                    <v-col>
                        <v-autocomplete 
                            label="Responsável"
                            :items="responsaveis"
                            item-text="nome"
                            item-value="id"
                            dense
                            clearable
                            multiple
                            @input="applyFilter"
                            v-model="filtro.responsavel"
                        />
                    </v-col>
                    <v-col>
                        <v-autocomplete 
                            label="Setor do Solicitante"
                            :items="setores"
                            item-text="valor"
                            item-value="id"
                            dense
                            clearable
                            multiple
                            @input="applyFilter"
                            v-model="filtro.setor"
                        />
                    </v-col>
                    <v-col>
                        <v-autocomplete 
                            label="Prioridade"
                            :items="prioridades"
                            item-text="valor"
                            item-value="id"
                            dense
                            clearable
                            multiple
                            @input="applyFilter"
                            v-model="filtro.prioridade"
                        />
                    </v-col>
                    <v-col>
                        <v-select 
                            label="Status"
                            :items="status"
                            item-text="valor"
                            item-value="id"
                            dense
                            clearable
                            multiple
                            @input="applyFilter"
                            v-model="filtro.status"
                        />
                    </v-col>
                    <v-col>
                        <v-autocomplete 
                            label="Equipe"
                            :items="equipes"
                            item-text="valor"
                            item-value="id"
                            dense
                            clearable
                            multiple
                            @input="applyFilter"
                            v-model="filtro.equipe"
                        />
                    </v-col>
                    <v-col>
                        <v-text-field
                            label="Assunto"
                            dense
                            clearable
                            @input="applyFilter"
                            v-model="filtro.assunto"
                        />
                    </v-col>
                </v-row>
            </v-card-text>
        </v-card>

        <!-- Conteudo -->
        <draggable v-model="tarefas" @change="updatePosition" :move="checkMove">
            <sequencia-item :tarefa="tarefa" v-for="tarefa in tarefas" :key="tarefa.id" />
        </draggable>
        <v-snackbar v-model="snackbar" :color="color" dark>
            {{ mensagem }}
        </v-snackbar>
    </v-container>
</template>

<script>
import draggable from 'vuedraggable'

import Service from '@/services/TarefaService'
import SequenciaItem from '@/views/ti/demandas/SequenciaItem'
import Permissoes from '@/mixins/Permissoes'

export default {
    name: 'SequenciadorDemandas',

    components: {
        draggable,
        SequenciaItem
    },

    mixins: [
        Permissoes
    ],

    data: () => {
        return {
            tarefas: [],
            tarefasOriginal: [],
            snackbar: false,
            color: '',
            mensagem: '',
            solicitantes: [],
            responsaveis: [],
            setores: [],
            prioridades: [],
            status: [],
            equipes: [],
            filtro: {
                solicitante: [],
                responsavel: [],
                setor: [],
                prioridade: [],
                status: [],
                equipe: [],
                assunto: ''
            }
        }
    },

    mounted() {
        this.carregar()
    },

    methods: {
        carregar(reload = false) {
            Service.getTarefasTI(undefined, undefined, undefined, undefined, true, false, false, false).then(res => {
                this.tarefasOriginal = res.data.dados
                if (this.tarefasOriginal.length > 0) {
                    this.tarefasOriginal = this.tarefasOriginal.sort((a, b) => {
                        return Number(a.sequencia) < Number(b.sequencia) ? -1 : 1
                    });
                    this.applyFilter()
                }
                //Carregamento de combos
                if (!reload) {
                    this.loadCombos()
                }
            })
        },

        updatePosition(event) {
            console.log(event)
            Service.updSequencia({ tarefas: this.tarefas }).then(res => {
                if (res.status == 200) {
                    this.mensagem = res.data.mensagem 
                    this.color = 'green'
                    this.carregar(true)
                } else {
                    this.mensagem = res.data.mensagem 
                    this.color = 'red'
                }
                this.snackbar = true 
            }).catch(err => {
                console.log(err)
            })
        },

        loadCombos() {
            this.tarefas.forEach(item => {
                if (item.tarefa.idusuario) {
                    if (this.solicitantes.filter(i => i.id == item.tarefa.idusuario).length == 0) {
                        this.solicitantes.push({ id: item.tarefa.idusuario, nome: item.tarefa.usuario.nome })
                    }
                }
                if (item.idresponsavel) {
                    if (this.responsaveis.filter(i => i.id == item.idresponsavel).length == 0) {
                        this.responsaveis.push({ id: item.idresponsavel, nome: item.responsavel.nome })
                    }
                }
                if (item.idprioridade) {
                    if (this.prioridades.filter(i => i.id == item.idprioridade).length == 0) {
                        this.prioridades.push(item.prioridade)
                    }
                }
                if (item.idstatus) {
                    if (this.status.filter(i => i.id == item.idstatus).length == 0) {
                        this.status.push(item.status)
                    }
                }
                if (item.idequipe) {
                    if (this.equipes.filter(i => i.id == item.idequipe).length == 0) {
                        this.equipes.push(item.equipe)
                    }
                }
                if (item.idsetor) {
                    if (this.equipes.filter(i => i.id == item.idsetor).length == 0) {
                        this.setores.push(item.setor)
                    }
                }
            })
        },

        applyFilter() {
            this.tarefas = this.tarefasOriginal.filter(item => {
                let ret = true
                if (this.filtro.solicitante.length > 0) {
                    if (!this.filtro.solicitante.includes(item.tarefa.idusuario)) {
                        ret = false 
                    }                    
                }
                if (this.filtro.responsavel.length > 0) {
                    if (!this.filtro.responsavel.includes(item.idresponsavel)) {
                        ret = false 
                    }                    
                }
                if (this.filtro.setor.length > 0) {
                    if (!this.filtro.setor.includes(Number(item.idsetor))) {
                        ret = false 
                    }                    
                }
                if (this.filtro.prioridade.length > 0) {
                    if (!this.filtro.prioridade.includes(Number(item.idprioridade))) {
                        ret = false 
                    }                    
                }
                if (this.filtro.status.length > 0) {
                    if (!this.filtro.status.includes(Number(item.idstatus))) {
                        ret = false 
                    }                    
                }
                if (this.filtro.equipe.length > 0) {
                    if (!this.filtro.equipe.includes(Number(item.idequipe))) {
                        ret = false 
                    }                    
                }
                if (this.filtro.assunto != '') {
                    if (!item.assunto.toLowerCase().match(this.filtro.assunto.toLowerCase())) {
                        ret = false 
                    }                    
                }
                return ret
            })
        },

        checkMove() {
            if (!this.$can('ti_ordenardemandas')) {
                return false
            }
            if (this.filtro.responsavel.length != 1) {
                this.mensagem = "Selecione um responsável para ordenar as tarefas"
                this.color = 'orange'
                this.snackbar = true
                return false
            } 
            return true
        }
    },



}
</script>