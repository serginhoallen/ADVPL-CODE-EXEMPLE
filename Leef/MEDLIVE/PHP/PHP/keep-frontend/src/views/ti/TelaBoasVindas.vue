<template>
    <v-container fluid>
        <v-row>
            <v-col cols="2">
                <v-autocomplete
                    dense 
                    :items="empresas"
                    item-text="nome"
                    item-value="id"
                    label="Empresas"
                    v-model="empresaSel"
                    @input="filtrar"
                />
            </v-col>
            <v-col>
                <v-btn dark small color="primary" @click="edtEmpresa = {}; dlgEmpresa = true"><v-icon small>mdi-plus</v-icon></v-btn>
                <v-btn dark small color="orange" @click="editarEmpresa" class="ml-2"><v-icon small>mdi-pencil</v-icon></v-btn>
            </v-col>
            <v-col class="flex-end">
                <v-btn right dark small color="secondary" :href="previewSrc" class="ml-2" target="_blank">Ver Preview</v-btn>
            </v-col>
        </v-row>
        <v-row>
            <v-col>
                <v-card>
                    <v-data-table
                        show-select
                        :items="visitantesFilter"
                        :headers="visitanteHeader"
                        v-model="telaSel"
                        :loading="loading"
                    >
                        <template v-slot:top>
                            <v-toolbar flat dense>
                                <v-toolbar-title>Visitantes</v-toolbar-title>
                                <v-spacer />
                                <v-btn color="primary" dark small @click="edtVisitante = {}; dlgVisitante = true" :disabled="!empresaSel">Cadastrar Novo</v-btn>
                            </v-toolbar>
                        </template>

                        <template v-slot:[`item.foto`]="{item}">
                            <v-avatar size="40">
                                <img :src="item.foto">
                            </v-avatar>
                        </template>

                        <template v-slot:[`item.acoes`]="{item}">
                            <v-btn small icon @click="editarVisitante(item)"><v-icon color="blue">mdi-pencil</v-icon></v-btn>
                            <v-btn small icon><v-icon color="red" @click="visitanteSel = item.id; dlgDelVisitante = true">mdi-delete</v-icon></v-btn>
                        </template>
                    </v-data-table>
                    <confirm-dialog @result="excluirVisitante" v-model="dlgDelVisitante">
                        <h2>Confirma a exclusão do visitante?</h2>
                    </confirm-dialog>

                    <v-card-actions class="pb-2 justify-center">
                        <v-btn color="success" @click="aplicar">Aplicar</v-btn>
                    </v-card-actions>
                </v-card>
            </v-col>
        </v-row>

        <v-row>
            <v-col>
                <v-data-table
                    :loading="loading"
                    :items="visitantesTela"
                    :headers="visitanteTHeader"
                >
                    <template v-slot:top>
                        <v-toolbar flat dense>
                            <v-toolbar-title>Visitantes em Tela</v-toolbar-title>
                            <v-spacer />
                            <v-btn color="primary" dark small @click="edtVisitante = {}; dlgVisitante = true" :disabled="!empresaSel">Cadastrar Novo</v-btn>
                        </v-toolbar>
                    </template>

                    <template v-slot:[`item.foto`]="{item}">
                        <v-avatar size="40">
                            <img :src="item.foto">
                        </v-avatar>
                    </template>

                    <template v-slot:[`item.acoes`]="{item}">
                        <v-btn small icon @click="retirarVisitante(item)"><v-icon color="red">mdi-close</v-icon></v-btn>
                    </template>
                </v-data-table>
            </v-col>
        </v-row>

        <!-- Dialogo Empresa -->
        <v-dialog v-model="dlgEmpresa" width="450px" persistent>
            <v-card>
                <v-toolbar dense dark color="primary">
                    <v-toolbar-title>Cadastro de Empresa Visitante</v-toolbar-title>
                </v-toolbar>
                <v-card-text class="pt-4">
                    <v-text-field label="Nome" v-model="edtEmpresa.nome" counter="50" dense />
                    <v-file-input label="Foto" v-model="edtEmpresa.arquivo" dense />
                    <v-img :src="edtEmpresa.foto" contain max-height="100px"/>
                </v-card-text>
                <v-card-actions class="pb-2 justify-center">
                    <v-btn color="success" dark @click="salvarEmpresa" :loading="salvando">Salvar</v-btn>
                    <v-btn color="error" dark @click="edtEmpresa = {}; empresaEditMode = false, dlgEmpresa = false">Cancelar</v-btn>
                </v-card-actions>
            </v-card>
        </v-dialog>
        <!-- Dialogo Visitante -->
        <v-dialog v-model="dlgVisitante" width="450px" persistent>
            <v-card>
                <v-toolbar dense dark color="primary">
                    <v-toolbar-title>Cadastro de Visitante</v-toolbar-title>
                </v-toolbar>
                <v-card-text class="pt-4">
                    <v-text-field label="Nome" v-model="edtVisitante.nome" counter="50" dense />
                    <v-text-field label="Apelido" v-model="edtVisitante.apelido" counter="50" dense />
                    <v-file-input label="Foto" v-model="edtVisitante.arquivo" dense />
                    <v-img :src="edtVisitante.foto" contain max-height="100px"/>
                </v-card-text>
                <v-card-actions class="pb-2 justify-center">
                    <v-btn color="success" dark @click="salvarVisitante" :loading="salvando">Salvar</v-btn>
                    <v-btn color="error" dark @click="edtVisitante = {}; visitanteEditMode = false, dlgVisitante = false">Cancelar</v-btn>
                </v-card-actions>
            </v-card>
        </v-dialog>
        <v-snackbar v-model="salvo" color="primary">
            Processo realizado com sucesso!
        </v-snackbar>
    </v-container>
</template>

<script>
import Service from '@/services/HelpersService'
import ConfirmDialog from '@/components/Shared/ConfirmDialog.vue'

export default {
    name: 'TelaBoasVindas',

    components: { ConfirmDialog },

    data: () => {
        return {
            visitantes: [],
            visitantesTela: [],
            visitantesFilter: [],
            empresas: [],
            empresaSel: null,
            edtEmpresa: {},
            dlgEmpresa: false,
            empresaEditMode: false,
            edtVisitante: {},
            dlgVisitante: false,
            visitanteEditMode: false,
            visitanteSel: null,
            salvando: false,
            telaSel: [],
            dlgDelVisitante: false,
            salvo: false,
            loading: false,
            visitanteHeader: [
                { text:"Nome", align:"start", sortable: true, value:"nome" },
                { text:"Apelido", align:"start", sortable: true, value:"apelido" },
                { text:"Foto", align:"start", sortable: true, value:"foto" },
                { text:"Ações", align:"center", sortable: false, value:"acoes", width: "100px"}

            ],
            visitanteTHeader: [
                { text:"Nome", align:"start", sortable: true, value:"nome" },
                { text:"Apelido", align:"start", sortable: true, value:"apelido" },
                { text:"Foto", align:"start", sortable: true, value:"foto" },
                { text:"Empresa", align:"start", sortable: true, value:"empresa.nome" },
                { text:"Ações", align:"center", sortable: false, value:"acoes", width: "100px"}
            ]

        }
    },

    methods: {
        carregar() {
            this.loading = true
            Service.getVisitantes().then(res => {
                let tudo = res.data.dados
                this.visitantes = tudo.filter(i => i.tipo == 'V')
                this.empresas = tudo.filter(i => i.tipo == 'E')
                this.visitantesTela = tudo.filter(i => i.tela == 1 && i.tipo == 'V')
                this.filtrar()
            }).finally(() => {
                this.loading = false
            })
        },

        editarEmpresa() {
            if (!this.empresaSel) return 
            this.edtEmpresa = this.empresas.find(r => r.id == this.empresaSel)
            this.empresaEditMode = true
            this.dlgEmpresa = true
        },

        editarVisitante(visitante) {
            this.edtVisitante = visitante
            this.visitanteSel = visitante.id
            this.visitanteEditMode = true
            this.dlgVisitante = true
        },

        retirarVisitante(item) {
            item.tela = 0
            console.log(item)
            Service.putVisitante(item, item.id).then(res => {
                if (res.status == 200) {
                    this.carregar()
                }
            })
        },

        salvarEmpresa() {
            if (this.empresaEditMode) {
                Service.putVisitante(this.edtEmpresa, this.empresaSel).then(res => {
                    if (res.status == 200) {
                        this.edtEmpresa = {}
                        this.empresaEditMode = false
                        this.dlgEmpresa = false
                        this.carregar()
                    }
                })
            } else {
                this.edtEmpresa.tipo = 'E'
                Service.postVisitante(this.edtEmpresa).then(res => {
                    if (res.status == 201) {
                        this.edtEmpresa = {}
                        this.empresaEditMode = false
                        this.dlgEmpresa = false
                        this.carregar()
                    }
                })
            }
        },

        salvarVisitante() {
            if (this.visitanteEditMode) {
                Service.putVisitante(this.edtVisitante, this.visitanteSel).then(res => {
                    if (res.status == 200) {
                        this.edtVisitante = {}
                        this.visitanteEditMode = false
                        this.dlgVisitante = false
                        this.carregar()
                    }
                })
            } else {
                this.edtVisitante.tipo = 'V'
                this.edtVisitante.idempresa = this.empresaSel
                Service.postVisitante(this.edtVisitante).then(res => {
                    if (res.status == 201) {
                        this.edtVisitante = {}
                        this.visitanteEditMode = false
                        this.dlgVisitante = false
                        this.carregar()
                    }
                })
            }
        }, 

        excluirVisitante(event) {
            if (event) {
                Service.deleteVisitante(this.visitanteSel).then(resp => {
                    this.visitanteSel = null 
                    this.carregar()
                })
            }
        },

        filtrar() {
            this.visitantesFilter = this.visitantes.filter(r => r.idempresa == this.empresaSel && r.tipo == 'V')
        }, 

        aplicar() {
            Service.aplicarVisitantes({
                visitantes: this.telaSel
            }).then(res => {
                if (res.status == 200) {
                    this.salvo = true
                    this.carregar()
                }
            })
        }
    },

    beforeMount() {
        this.carregar()
        console.log(process.env.VUE_APP_API_URL)
    },

    computed: {
        previewSrc: function() {
            return process.env.VUE_APP_API_URL.replace('/api', '/telaboasvindas')
        }
    }
}
</script>

<style scoped>
    .editor {
        color: black;
    }

    .frame {
        display: flex;
        width: 3840px;
        height: 2160px;
        border: 0;

        -ms-transform: scale(0.25);
        -moz-transform: scale(0.25);
        -o-transform: scale(0.25);
        -webkit-transform: scale(0.25);
        transform: scale(0.25);

        -ms-transform-origin: 0 0;
        -moz-transform-origin: 0 0;
        -o-transform-origin: 0 0;
        -webkit-transform-origin: 0 0;
        transform-origin: 0 0;
    }
</style>