<template>
    <v-dialog v-model="show" max-width="950px" persistent>
        <v-card>
            <v-toolbar color="primary" dark dense>
                <v-toolbar-title>Justifique seus clientes inativos antes de continuar</v-toolbar-title>
            </v-toolbar>
            <v-card-text class="align-center justify-center py-2">
                <v-data-table 
                    :headers="headers"
                    :items="$store.state.clientesInativos"
                >
                    <template v-slot:item.action="{ item }">
                        <div style="display:flex" class="justify-center align-center">
                            <v-btn icon samll @click="openInteracao(item.id)">
                                <v-icon size="20" color="red">mdi-account-convert</v-icon>
                            </v-btn>
                        </div>
                    </template>
                </v-data-table>
                <v-dialog width="400px" v-model="dlgInteragir">
                    <v-card>
                        <v-toolbar color="primary" dark dense>
                            <v-toolbar-title>Justificativa</v-toolbar-title>
                        </v-toolbar>
                        <v-card-text>
                            <v-form ref="form">
                                <v-textarea 
                                    :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                                    v-model="justificativa"
                                    placeholder="Justifique a inativação"
                                />
                            </v-form>
                        </v-card-text>
                        <v-card-actions class="pb-2 justify-center">
                            <v-btn color="success" dark @click="doInteracao" :loading="salvando">Interagir</v-btn>
                            <v-btn color="error" dark @click="dlgInteragir = false; editedId = null; justificativa = ''">Cancelar</v-btn>
                        </v-card-actions>
                    </v-card>
                </v-dialog >
            </v-card-text>
        </v-card>
    </v-dialog>
</template>

<script>
import ClienteService from '../services/ClienteService'

export default {
    name: 'DlgClienteInativo',
    props: {
        value: Boolean
    },
    data() {
        return {
            dlgInteragir: false,
            editedId: null,
            justificativa: '',
            salvando: false,
            headers: [
                {
                    value: "A1_COD",
                    text: "Código",
                    sortable: true,
                },
                {
                    value: "A1_LOJA",
                    text: "Loja",
                    sortable: true,
                },
                {
                    value: "A1_NOME",
                    text: "Nome",
                    sortable: true,
                },
                {
                    value: "dias_sem_compra",
                    text: "Dias Sem Compra",
                    sortable: true,
                    align: 'end'
                },
                {
                    value: "action",
                    text: "Ações",
                    sortable: false,
                    align: "center",
                },
            ],
        }
    },
    computed: {
        show: {
            get() {
                return this.value
            },
            set(value) {
                this.$emit('input', value)
            }
        }
    },
    methods: {
        openInteracao(id) {
            this.editedId = id 
            this.dlgInteragir = true
        },

        async doInteracao() {
            const valid = this.$refs.form.validate()
            if (valid && this.editedId) { 
                this.salvando = true
                const resp = await ClienteService.sendJustificativa({id: this.editedId, justificativa: this.justificativa})
                if (!resp.erro) {
                    this.$store.dispatch('verificaInativos')
                    this.editedId = null
                    this.justificativa = ''
                    this.dlgInteragir = false
                }
                this.salvando = false
            }
        }
    }
}
</script>
