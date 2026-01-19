<template>
    <v-card v-if="clientes.length > 0" class="pt-2">
        <v-card-title>
            <p class="text-center">Clientes Inativando</p>
        </v-card-title>
        <v-data-table :headers="headers" :items="clientes" dense>
            <template v-slot:[`item.ultima_interacao`]="{ item }">
                <span v-if="item.ultima_interacao">{{new Date(item.ultima_interacao).toLocaleString()}}</span>
            </template>
            <template v-slot:[`item.action`]="{ item }">
                <div style="display: flex" class="justify-center align-center">
                    <v-btn icon x-small @click="openInteracao(item.id)">
                        <v-icon size="20" color="red"
                            >mdi-account-convert</v-icon
                        >
                    </v-btn>
                </div>
            </template>
        </v-data-table>
        <v-dialog width="400px" v-model="dlgInteragir">
            <v-card>
                <v-toolbar color="primary" dark dense>
                    <v-toolbar-title>Interação</v-toolbar-title>
                </v-toolbar>
                <v-card-text>
                    <v-form ref="form">
                        <v-textarea
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            v-model="justificativa"
                            placeholder="Digite sua Interação"
                        />
                    </v-form>
                </v-card-text>
                <v-card-actions class="pb-2 justify-center">
                    <v-btn
                        color="success"
                        dark
                        @click="doInteracao"
                        :loading="salvando"
                        >Interagir</v-btn
                    >
                    <v-btn
                        color="error"
                        dark
                        @click="
                            dlgInteragir = false;
                            editedId = null;
                            justificativa = '';
                        "
                        >Cancelar</v-btn
                    >
                </v-card-actions>
            </v-card>
        </v-dialog>
    </v-card>
</template>

<script>
import ClienteService from "@/services/ClienteService";

export default {
    name: "ClientesInativandoTable",
    data: () => {
        return {
            dlgInteragir: false,
            editedId: null,
            interacao: '',
            salvando: false,
            clientes: [],
            justificativa: '',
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
                    value: "A1_TEL",
                    text: "Telefone",
                    sortable: true,
                },
                {
                    value: "A1_CONTATO",
                    text: "Contato",
                    sortable: true,
                },
                {
                    value: "ultima_interacao",
                    text: "Últ. Interação",
                    sortable: true,
                    align: "end",
                },
                {
                    value: "dias_restantes",
                    text: "Diase Restantes",
                    sortable: true,
                    align: "end",
                },
                {
                    value: "action",
                    text: "Ações",
                    sortable: false,
                    align: "center",
                },
            ],
        };
    },

    mounted() {
        this.carregar();
    },

    methods: {
        carregar() {
            ClienteService.clientesInativando().then((res) => {
                this.clientes = res.data.dados;
            });
        },

        openInteracao(id) {
            this.editedId = id 
            this.dlgInteragir = true
        },

        async doInteracao() {
            const valid = this.$refs.form.validate()
            if (valid && this.editedId) { 
                this.salvando = true
                const resp = await ClienteService.sendInteracao({id: this.editedId, descricao: this.justificativa})
                if (!resp.erro) {
                    this.$store.dispatch('verificaInativos')
                    this.editedId = null
                    this.justificativa = ''
                    this.dlgInteragir = false
                }
                this.salvando = false
            }
        }
    },
};
</script>