<template>
    <v-card>
        <v-toolbar dense color="secondary" dark class="mb-4">
            <v-toolbar-title>
                <span>{{ title }}</span>
            </v-toolbar-title>
        </v-toolbar>
        <v-card-text class="pt-4">
            <v-form ref="form">
                <v-row>
                    <v-col :cols="!userMode ? 7 : 12" class="py-2">
                        <v-text-field v-model="tarefa.assunto" dense label="Assunto" :rules="[(v) => !!v || 'Campo não pode ser vazio!']" :disabled="!userMode && userLogadoCons.admin != '1'" />
                    </v-col>
                    <v-col v-if="!userMode" class="py-2">
                        <v-autocomplete dense :items="solicitantes" item-value="idusuario" item-text="nome" label="Solicitante" v-model="tarefa.idusuario" :loading="loadingCombos" :rules="[(v) => !!v && !userMode || 'Campo não pode ser vazio!']" :disabled="userLogadoCons.admin != '1'" />
                    </v-col>
                    <v-col v-if="!userMode" class="py-2">
                        <v-autocomplete dense :items="setores" item-value="id" item-text="valor" label="Setor" v-model="tarefa.idsetor" :loading="loadingCombos" :rules="[(v) => !!v && !userMode || 'Campo não pode ser vazio!']" :disabled="userLogadoCons.admin != '1'" />
                    </v-col>
                </v-row>
                <v-row>
                    <v-col class="py-1">
                        <v-textarea v-model="tarefa.descricao" label="Relato" dense rows="2" :rules="[(v) => !!v || 'Campo não pode ser vazio!']" :disabled="!userMode && userLogadoCons.admin != '1'" />
                    </v-col>
                </v-row>
                <v-row v-if="!userMode">
                    <v-col class="py-1">
                        <v-autocomplete dense :items="responsaveis" item-value="idusuario" item-text="nome" label="Responsável" v-model="tarefa.idresponsavel" :loading="loadingCombos" :rules="[(v) => !!v && !userMode || 'Campo não pode ser vazio!']" :disabled="userLogadoCons.admin != '1'" />
                    </v-col>
                    <v-col class="py-1">
                        <v-select dense :items="equipes" item-value="id" item-text="valor" label="Equipe" v-model="tarefa.idequipe" :loading="loadingCombos" @input="changeEquipe" :rules="[(v) => !!v && !userMode || 'Campo não pode ser vazio!']" :disabled="userLogadoCons.admin != '1'" />
                    </v-col>
                    <v-col class="py-1">
                        <v-select dense :items="categorias" item-value="id" item-text="valor" label="Categoria" v-model="tarefa.idcategoria" :loading="loadingCombos" @input="changeCategoria" :disabled="tarefa.idequipe == null || tarefa.idequipe == 0 || userLogadoCons.admin != '1'" :rules="[(v) => !!v && !userMode || 'Campo não pode ser vazio!']" />
                    </v-col>
                    <v-col class="py-1">
                        <v-select dense :items="subcategorias" item-value="id" item-text="valor" label="SubCategoria" v-model="tarefa.idsubcategoria" :loading="loadingCombos" :disabled="tarefa.idcategoria == null || tarefa.idcategoria == 0 || userLogadoCons.admin != '1'" :rules="[(v) => !!v && !userMode || 'Campo não pode ser vazio!']" />
                    </v-col>
                </v-row>
                <v-row v-if="!userMode">
                    <v-col class="py-1">
                        <v-select dense :items="origens" item-value="id" item-text="valor" label="Origem" v-model="tarefa.idorigem" :loading="loadingCombos" :rules="[(v) => !!v && !userMode || 'Campo não pode ser vazio!']" :disabled="userLogadoCons.admin != '1'" />
                    </v-col>
                    <v-col class="py-1">
                        <v-select dense :items="status" item-value="id" item-text="valor" label="Status" v-model="tarefa.idstatus" :loading="loadingCombos" :rules="[(v) => !!v && !userMode || 'Campo não pode ser vazio!']" :disabled="userLogadoCons.admin != '1'" />
                    </v-col>
                    <v-col class="py-1">
                        <v-select dense :items="naturezas" item-value="id" item-text="valor" label="Natureza" v-model="tarefa.idnatureza" :loading="loadingCombos" :rules="[(v) => !!v && !userMode || 'Campo não pode ser vazio!']" :disabled="userLogadoCons.admin != '1'" />
                    </v-col>
                </v-row>
                <v-row v-if="!userMode">
                    <v-col class="py-1">
                        <v-text-field type="date" label="Prazo" v-model="tarefa.prazo" dense :disabled="userLogadoCons.admin != '1'" />
                    </v-col>
                    <v-col class="py-1">
                        <v-select dense :items="prioridades" item-value="id" item-text="valor" label="Prioridade" v-model="tarefa.idprioridade" :loading="loadingCombos" :rules="[(v) => !!v && !userMode || 'Campo não pode ser vazio!']" :disabled="userLogadoCons.admin != '1'" />
                    </v-col>
                    <v-col class="py-1">
                        <v-text-field type="number" label="Grau de Prioridade" v-model="tarefa.grau_prioridade" dense/>
                    </v-col>
                </v-row>
                <v-row v-if="userMode">
                    <v-col class="py-1">
                        <file-drag-drop flat chips dense v-model="tarefa.arquivos" />
                    </v-col>
                </v-row>
            </v-form>
        </v-card-text>
        <v-card-actions class="pb-2 justify-center">
            <v-btn v-if="!idtarefa && !userMode" color="orange" dark @click="finalizar" :loading="salvando">Finalizar</v-btn>
            <v-btn color="success" dark @click="salvar" :loading="salvando">Confirmar</v-btn>
            <v-btn color="error" dark @click="$emit('handle-cancel')" :loading="salvando">Cancelar</v-btn>
        </v-card-actions>
        <v-dialog v-model="dlgFinalizacao" persistent width="500px">
            <form-finalizacao-tarefa @handle-cancel="dlgFinalizacao = false" @handle-finish="afterFinalizar" :dados="tarefa" :persistent="true"/>
        </v-dialog>
    </v-card>
</template>

<script>
import Helpers from '@/services/HelpersService'
import Service from '@/services/TarefaService'
import FileDragDrop from '../FileDragDrop.vue'
import FormFinalizacaoTarefa from './FormFinalizacaoTarefa.vue';

export default {
    name: "FormTarefa",

    components: { FileDragDrop, FormFinalizacaoTarefa }, 

    props: {
        idtarefa: { default: null },
        dados: { default: null },
        userMode: { default: false, type: Boolean },
        title: { default: 'Cadastro de Tarefa', type: String }
    },

    data: () => {
        return {
            tarefa: {},
            loadingCombos: false,
            prioridades: [],
            responsaveis: [],
            solicitantes: [],
            equipes: [],
            categorias: [],
            categoriasAux: [],
            subcategorias: [],
            subcategoriasAux: [],
            origens: [],
            status: [],
            setores: [],
            naturezas: [],
            salvando: false,
            userLogadoCons: JSON.parse(localStorage.usuario),
            dlgFinalizacao: false
        };
    },

    methods: {
        salvar() {
            if (!this.$refs.form.validate()) return 

            this.salvando = true
            if (this.idtarefa) {
                Service.editTarefaTI(this.idtarefa, this.tarefa).then(res => {
                    this.$emit('handle-save', this.tarefa)
                    this.tarefa = {}
                }).finally(() => {
                    this.salvando = false
                })
            } else {
                if (this.userMode) {
                    this.tarefa.chamado = true
                }
                Service.newTarefaTI(this.tarefa).then(res => {
                    this.$emit('handle-save', this.tarefa)
                    this.tarefa = {}
                }).finally(() => {
                    this.salvando = false
                })
            }
        },

        async finalizar() {
            if (!this.$refs.form.validate()) return
            let resp = await Service.newTarefaTI(this.tarefa)
            if (resp.status == 201) {
                this.tarefa = resp.data.dados
                this.dlgFinalizacao = true
            }
        },

        afterFinalizar(event) {
            this.dlgFinalizacao = false; 
            this.$emit('handle-save', event)
            this.tarefa = {}
        },

        carregarCombos() {
            this.loadingCombos = true
            Promise.all([
                Helpers.getTabGenerica('T11'),
                Helpers.comboUsuarios(),
                Helpers.getTabGenerica('T8'),
                Helpers.getTabGenerica('T9'),
                Helpers.getTabGenerica('T10'),
                Helpers.getTabGenerica('T12'),
                Helpers.getTabGenerica('T13'),
                Helpers.getTabGenerica('T14'),
                Helpers.getTabGenerica('T15'),
            ]).then(values => {
                this.prioridades = values[0].data.dados
                this.solicitantes = values[1].data.dados
                this.responsaveis = this.solicitantes.filter(i => i.setor == 'TI')
                this.equipes = values[2].data.dados
                this.categorias = values[3].data.dados
                this.categoriasAux = values[3].data.dados
                this.subcategorias = values[4].data.dados
                this.subcategoriasAux = values[4].data.dados
                this.origens = values[5].data.dados
                this.status = values[6].data.dados
                this.naturezas = values[7].data.dados
                this.setores = values[8].data.dados
            }).finally(() => {
                this.loadingCombos = false 
            })
        },

        changeEquipe(reset = true) {
            if (reset) {
                this.tarefa.idcategoria = null
                this.tarefa.idsubcategoria = null
            }
            this.categorias = this.categoriasAux.filter(i => i.idrelacionado == this.tarefa.idequipe);
        },

        changeCategoria(reset = true) {
            if (reset) {
                this.tarefa.idsubcategoria = null
            }
            this.subcategorias = this.subcategoriasAux.filter(i => i.idrelacionado == this.tarefa.idcategoria);
        }
    },

    beforeMount() {
        this.carregarCombos()
    },

    watch: {
        idtarefa: {
            deep: true,
            immediate: true,
            handler: function (val) {
                if (val) {
                   this.tarefa = this.dados
                   this.changeEquipe(false)
                   this.changeCategoria(false)
                } else {
                    this.tarefa = {};
                }
            },
        },
    }
};
</script>